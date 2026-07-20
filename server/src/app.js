const cors = require('cors');
const express = require('express');
const morgan = require('morgan');

const { env } = require('./config/env');
const { errorHandler } = require('./middlewares/error-handler');
const { notFoundHandler } = require('./middlewares/not-found-handler');
const { apiRouter } = require('./routes');

function createApp() {
  const app = express();

  app.disable('x-powered-by');

  app.use(cors({ origin: env.corsOrigin }));
  app.use(morgan(env.nodeEnv === 'production' ? 'combined' : 'dev'));
  app.use(express.json());
  app.use(express.urlencoded({ extended: true }));

  app.get('/', (_req, res) => {
    res.json({
      message: 'ProovIt API is running.',
    });
  });

  app.use('/api', apiRouter);

  app.use(notFoundHandler);
  app.use(errorHandler);

  return app;
}

module.exports = {
  createApp,
};
