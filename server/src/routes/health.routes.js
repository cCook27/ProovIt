const express = require('express');

const { env } = require('../config/env');

const healthRouter = express.Router();

healthRouter.get('/', (_req, res) => {
  res.json({
    ok: true,
    service: 'proovit-server',
    environment: env.nodeEnv,
  });
});

module.exports = {
  healthRouter,
};
