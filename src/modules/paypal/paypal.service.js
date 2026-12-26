'use strict';
const config = require('../../config/env');
const ApiError = require('../../utils/ApiError');
const eventsService = require('../events/events.service');
const donationsRepo = require('../donations/donations.repository');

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

const createOrder = async ({ amount, currency = 'USD', description = 'Geophysical Society of Tulsa', customId }) => {
  const numericAmount = Number(amount);
  if (!Number.isFinite(numericAmount) || numericAmount <= 0) {
    throw ApiError.badRequest('Payment amount must be greater than zero.');
  }

  const accessToken = await getAccessToken();
  const payload = {
    intent: 'CAPTURE',
    purchase_units: [
      {
        amount: {
          currency_code: currency,
          value: numericAmount.toFixed(2),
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
  };
};

const captureOrder = async ({ orderId, purpose, eventRegistrations, donation }, user) => {
  if (!orderId || !String(orderId).trim()) {
    throw ApiError.badRequest('PayPal order ID is required.');
  }

  const accessToken = await getAccessToken();
  const res = await fetch(`${config.paypal.apiBase}/v2/checkout/orders/${encodeURIComponent(orderId)}/capture`, {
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

  // Fulfill event registrations if provided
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
            attendee_type:  reg.attendee_type || 'member',
            guests:         Array.isArray(reg.guests) ? reg.guests : [],
            payment_method: 'paypal',
            payment_status: 'paid',
          },
          userId
        )
      )
    );
  }

  // Fulfill donation if provided
  let donationId = null;
  if (purpose === 'donation' && donation) {
    donationId = await donationsRepo.createDonation({
      donorName:     donation.donor_name || 'Anonymous',
      donorEmail:    donation.donor_email,
      amount:        capturedAmount || Number(donation.amount || 0),
      isMonthly:     Boolean(donation.is_monthly),
      paymentMethod: 'paypal',
      paymentStatus: 'completed',
      userId,
    });
  }

  return {
    orderId: data.id,
    captureId: captureUnit.id || null,
    status: data.status,
    amount: capturedAmount,
    payerEmail: data.payer?.email_address || null,
    registrationIds,
    donationId,
  };
};

module.exports = {
  getClientConfig,
  createOrder,
  captureOrder,
};
