const express = require('express');

const { requireAuth } = require('../auth/auth.middleware');
const { getCurrentUser } = require('./users.controller');

const usersRouter = express.Router();

usersRouter.get('/me', requireAuth, getCurrentUser);

module.exports = {
  usersRouter,
};
