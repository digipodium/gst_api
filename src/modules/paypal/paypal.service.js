'use strict';
const config = require('../../config/env');
const db = require('../../config/db');
const ApiError = require('../../utils/ApiError');
const eventsRepo = require('../events/events.repository');
const eventsService = require('../events/events.service');
const donationsRepo = require('../donations/donations.repository');
const membersRepo = require('../members/members.repository');
const settingsRepo = require('../settings/settings.repository');

const getClientConfig = () => ({
  clientId: config.paypal.clientId,
  currency: 'USD',
  enabled: Boolean(config.paypal.clientId && config.paypal.clientSecret),
});

const getAccessToken = async () => {
  const { clientId, clientSecret, apiBase } = config.paypal;
  if (!clientId || !clientSecret) {
    throw ApiError.internal('PayPal is not configured on the server.');
  }

  const auth = Buffer.from(`${clientId}:${clientSecret}`).toString('base64');
  const res = await fetch(`${apiBase}/v1/oauth2/token`, {
    method: 'POST',
    headers: {
      Authorization: `Basic ${auth}`,
      'Content-Type': 'application/x-www-form-urlencoded',
    },
    body: 'grant_type=client_credentials',
  });

  const data = await res.json();
  if (!res.ok || !data.access_token) {
    console.error('PayPal OAuth error:', data);
    throw ApiError.badRequest(data.error_description || 'Failed to authenticate with PayPal');
  }
  return data.access_token;
};

/**
 * Compute authoritative server-side payment amount for a given checkout purpose.
 */
const resolveExpectedAmount = async ({ purpose, amount, eventRegistrations }, user) => {
  if (purpose === 'event_checkout' && Array.isArray(eventRegistrations) && eventRegistrations.length > 0) {
    const settings = await settingsRepo.getSettings().catch(() => ({}));
    const userId = user?.id || null;
    const member = userId ? await membersRepo.getMemberByUserId(userId) : null;
    let total = 0;

    for (const reg of eventRegistrations) {
      const ev = await eventsRepo.getEventById(Number(reg.eventId));
      if (!ev) throw ApiError.notFound(`Event #${reg.eventId} not found`);
      if (ev.status !== 'upcoming') throw ApiError.badRequest(`Event "${ev.title}" is not open for registration`);

      const type = reg.attendee_type || 'guest';
      if (type === 'member' && (!member || member.status !== 'active')) {
        throw ApiError.forbidden('An active membership is required for member ticket pricing.');
      }

      let primaryPrice = 0;
      if (type === 'custom' && ev.custom_ticket_name) {
        primaryPrice = Number(ev.custom_ticket_cost) || 0;
      } else if (type === 'member') {
        primaryPrice = Number(ev.member_ticket_cost) || Number(settings.member_ticket_cost) || Number(ev.ticket_cost) || 0;
      } else {
        primaryPrice = Number(ev.non_member_ticket_cost) || Number(settings.non_member_ticket_cost) || Number(ev.ticket_cost) || 0;
      }

      const guestPrice = Number(ev.non_member_ticket_cost) || Number(settings.non_member_ticket_cost) || Number(ev.ticket_cost) || 0;
      const guestCount = Array.isArray(reg.guests) ? reg.guests.filter((g) => g && String(g).trim()).length : 0;
      total += primaryPrice + guestPrice * guestCount;
    }

    return Number(total.toFixed(2));
  }

  if (purpose === 'membership_renewal') {
    if (!user?.id) throw ApiError.unauthorized('Please sign in to renew your membership.');
    const member = await membersRepo.getMemberByUserId(user.id);
    if (!member) throw ApiError.notFound('Member profile not found.');
    if (member.status === 'pending') {
      throw ApiError.forbidden('Pending applications must be approved by an admin before renewal.');
    }

    const settings = await settingsRepo.getSettings().catch(() => ({}));
    const defaults = { student: 80, professional: 110, corporate: 150 };
    const tierKey = member.tier || 'professional';
    const configured = Number(settings[`tier_${tierKey}_price`]);
    const price = Number.isFinite(configured) && configured > 0 ? configured : (defaults[tierKey] || 110);
    return Number(price.toFixed(2));
  }

  // Donation or fallback: validate positive numeric amount
  const numericAmount = Number(amount);
  if (!Number.isFinite(numericAmount) || numericAmount < 1) {
    throw ApiError.badRequest('Payment amount must be at least $1.00.');
  }
  return Number(numericAmount.toFixed(2));
};

const createOrder = async ({ amount, currency = 'USD', description = 'Geophysical Society of Tulsa', customId, purpose, eventRegistrations }, user) => {
  const authoritativeAmount = await resolveExpectedAmount({ purpose, amount, eventRegistrations }, user);
  if (authoritativeAmount <= 0) {
    throw ApiError.badRequest('Payment amount must be greater than zero.');
  }

  const accessToken = await getAccessToken();
  const payload = {
    intent: 'CAPTURE',
    purchase_units: [
      {
        amount: {
          currency_code: currency,
          value: authoritativeAmount.toFixed(2),
        },
        description: String(description).slice(0, 127),
        ...(customId ? { custom_id: String(customId).slice(0, 127) } : {}),
      },
    ],
    application_context: {
      shipping_preference: 'NO_SHIPPING',
      user_action: 'PAY_NOW',
    },
  };

  const res = await fetch(`${config.paypal.apiBase}/v2/checkout/orders`, {
    method: 'POST',
    headers: {
      Authorization: `Bearer ${accessToken}`,
      'Content-Type': 'application/json',
    },
    body: JSON.stringify(payload),
  });

  const data = await res.json();
  if (!res.ok || !data.id) {
    console.error('PayPal createOrder error:', data);
    throw ApiError.badRequest(data.message || 'Unable to create PayPal order');
  }

  return {
    orderId: data.id,
    status: data.status,
    amount: authoritativeAmount,
  };
};

const captureOrder = async ({ orderId, purpose, eventRegistrations, donation }, user) => {
  if (!orderId || !String(orderId).trim()) {
    throw ApiError.badRequest('PayPal order ID is required.');
  }
  const cleanOrderId = String(orderId).trim();

  // Replay protection: ensure this PayPal order has not already been captured/redeemed
  const [existingRows] = await db.execute('SELECT order_id FROM paypal_orders WHERE order_id = ?', [cleanOrderId]);
  if (existingRows.length > 0) {
    throw ApiError.conflict('This PayPal order has already been processed.');
  }

  // Compute authoritative expected amount before capturing
  const expectedAmount = await resolveExpectedAmount(
    { purpose, amount: donation?.amount || 1, eventRegistrations },
    user
  );

  const accessToken = await getAccessToken();
  const res = await fetch(`${config.paypal.apiBase}/v2/checkout/orders/${encodeURIComponent(cleanOrderId)}/capture`, {
    method: 'POST',
    headers: {
      Authorization: `Bearer ${accessToken}`,
      'Content-Type': 'application/json',
    },
  });

  const data = await res.json();
  if (!res.ok || data.status !== 'COMPLETED') {
    console.error('PayPal captureOrder error:', data);
    throw ApiError.badRequest(data.message || 'PayPal payment capture was not completed');
  }

  const captureUnit = data.purchase_units?.[0]?.payments?.captures?.[0] || {};
  const capturedAmount = Number(captureUnit.amount?.value || 0);
  const userId = user?.id || null;
  const userRole = user?.role || null;

  if (purpose !== 'donation' && capturedAmount + 0.01 < expectedAmount) {
    throw ApiError.badRequest(`Captured amount ($${capturedAmount.toFixed(2)}) is less than expected total ($${expectedAmount.toFixed(2)}).`);
  }

  // Record order to prevent replay
  await db.execute(
    'INSERT INTO paypal_orders (order_id, purpose, expected_amount, captured_amount, user_id) VALUES (?, ?, ?, ?, ?)',
    [cleanOrderId, purpose || 'general', expectedAmount, capturedAmount, userId]
  );

  // Fulfill event registrations
  let registrationIds = [];
  if (purpose === 'event_checkout' && Array.isArray(eventRegistrations) && eventRegistrations.length > 0) {
    registrationIds = await Promise.all(
      eventRegistrations.map((reg) =>
        eventsService.registerForEvent(
          Number(reg.eventId),
          {
            attendee_name:  reg.attendee_name,
            attendee_email: reg.attendee_email,
            company:        reg.company || undefined,
            dietary_notes:  reg.dietary_notes || undefined,
            attendee_type:  reg.attendee_type || 'guest',
            guests:         Array.isArray(reg.guests) ? reg.guests : [],
            payment_method: 'paypal',
            payment_status: 'paid',
          },
          userId,
          userRole
        )
      )
    );
  }

  // Fulfill membership renewal
  let renewed = false;
  if (purpose === 'membership_renewal' && userId) {
    const member = await membersRepo.getMemberByUserId(userId);
    if (member) {
      await membersRepo.renewMember(member.id, 12);
      renewed = true;
    }
  }

  // Fulfill donation (snake_case fields matching donations.repository.js)
  let donationId = null;
  if (purpose === 'donation' && donation) {
    donationId = await donationsRepo.createDonation(
      {
        donor_name:     donation.donor_name || 'Anonymous',
        donor_email:    donation.donor_email,
        amount:         capturedAmount || Number(donation.amount || 0),
        is_monthly:     Boolean(donation.is_monthly),
        payment_method: 'paypal',
        payment_status: 'completed',
      },
      userId
    );
  }

  return {
    orderId: data.id,
    captureId: captureUnit.id || null,
    status: data.status,
    amount: capturedAmount,
    payerEmail: data.payer?.email_address || null,
    registrationIds,
    donationId,
    renewed,
  };
};

module.exports = {
  getClientConfig,
  createOrder,
  captureOrder,
};
