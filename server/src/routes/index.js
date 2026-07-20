const express = require('express');

const { usersRouter } = require('../features/users/users.routes');
const { healthRouter } = require('./health.routes');

const apiRouter = express.Router();

apiRouter.use('/health', healthRouter);
apiRouter.use(usersRouter);

module.exports = {
  apiRouter,
};
