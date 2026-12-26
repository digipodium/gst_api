'use strict';
const express = require('express');
const router = express.Router();
const ctrl = require('./paypal.controller');
const { optionalAuth } = require('../../middleware/auth.middleware');

// GET  /api/paypal/config
router.get('/config', ctrl.getConfig);

// POST /api/paypal/create-order
router.post('/create-order', optionalAuth, ctrl.createOrder);

// POST /api/paypal/capture-order
router.post('/capture-order', optionalAuth, ctrl.captureOrder);

module.exports = router;
