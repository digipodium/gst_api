const cron = require('node-cron');
const db = require('../config/db');
const mailerService = require('../services/mailer.service');
const settingsRepo = require('../modules/settings/settings.repository');

const sendEventReminders = async () => {
  console.log('[Cron] Running scheduled job: sendEventReminders');
  try {
    const settings = await settingsRepo.getSettings().catch(() => ({}));
    const parsedHours = parseInt(settings.event_reminder_hours, 10);
    const reminderHours = Number.isFinite(parsedHours) && parsedHours > 0 ? parsedHours : 24;

    // Find published ('upcoming') events starting within the configured lead-time window
    const queryEvents = `
      SELECT id, title, event_date, start_time, location_type, location_name, location_address, location_url
      FROM events
      WHERE status = 'upcoming'
        AND TIMESTAMP(event_date, COALESCE(start_time, '00:00:00')) > NOW()
        AND TIMESTAMP(event_date, COALESCE(start_time, '00:00:00')) <= DATE_ADD(NOW(), INTERVAL ? HOUR)
    `;
    const [events] = await db.query(queryEvents, [reminderHours]);

    if (events.length === 0) {
      console.log(`[Cron] No events starting within ${reminderHours} hours.`);
      return;
    }

    for (const event of events) {
      // Get all non-refunded registrations for this event where a reminder hasn't been sent yet
      const queryRegs = `
        SELECT id, attendee_name, attendee_email
        FROM event_registrations
        WHERE event_id = ?
          AND reminder_sent = 0
          AND (payment_status IS NULL OR payment_status != 'refunded')
      `;
      const [registrations] = await db.query(queryRegs, [event.id]);

      if (registrations.length === 0) continue;

      console.log(`[Cron] Sending reminders (${reminderHours}h window) for event: ${event.title} (${registrations.length} attendees)`);

      for (const reg of registrations) {
        if (!reg.attendee_email) continue;

        try {
          const sent = await mailerService.sendEventReminderEmail(reg.attendee_email, event);
          if (sent) {
            await db.query('UPDATE event_registrations SET reminder_sent = 1 WHERE id = ?', [reg.id]);
          }
        } catch (emailErr) {
          console.error(`[Cron] Error sending reminder to ${reg.attendee_email}:`, emailErr);
        }
      }
    }
    console.log('[Cron] sendEventReminders job completed successfully.');
  } catch (error) {
    console.error('[Cron] Error in sendEventReminders job:', error);
  }
};

const checkMembershipExpirations = async () => {
  console.log('[Cron] Running scheduled job: checkMembershipExpirations');
  try {
    const [result] = await db.query(`
      UPDATE members 
      SET status = 'expired' 
      WHERE status = 'active' 
        AND expires_at IS NOT NULL 
        AND expires_at < NOW()
    `);
    if (result.affectedRows > 0) {
      console.log(`[Cron] Marked ${result.affectedRows} memberships as expired.`);
    }
  } catch (err) {
    console.error('[Cron] Error in checkMembershipExpirations job:', err);
  }
};

// Schedule background jobs
const initCronJobs = () => {
  // Check membership expirations immediately on startup
  checkMembershipExpirations();

  // Run membership expiration check daily at midnight (and every 6 hours)
  cron.schedule('0 */6 * * *', checkMembershipExpirations);
  console.log('[Cron] Membership expiration job scheduled (runs every 6 hours).');

  // Event reminders run every hour
  cron.schedule('0 * * * *', sendEventReminders);
  console.log('[Cron] Event reminder job scheduled (runs every hour).');
};

module.exports = {
  initCronJobs,
  sendEventReminders,
  checkMembershipExpirations
};
