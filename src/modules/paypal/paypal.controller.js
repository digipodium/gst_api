'use strict';
const { sendSuccess } = require('../../utils/response');
const service = require('./paypal.service');

const getConfig = (req, res, next) => {
  try {
    sendSuccess(res, 200, 'PayPal config', service.getClientConfig());
  } catch (err) {
    next(err);
  }
};

const createOrder = async (req, res, next) => {
  try {
    const result = await service.createOrder(req.body || {}, req.user);
    sendSuccess(res, 201, 'PayPal order created', result);
  } catch (err) {
    next(err);
  }
};

const captureOrder = async (req, res, next) => {
  try {
    const result = await service.captureOrder(req.body || {}, req.user);
    sendSuccess(res, 200, 'PayPal payment captured', result);
  } catch (err) {
    next(err);
  }
};

module.exports = {
  getConfig,
  createOrder,
  captureOrder,
};
