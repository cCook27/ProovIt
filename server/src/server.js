const { connectToMongo } = require('./config/mongo');
const { createApp } = require('./app');
const { env } = require('./config/env');
const { ensureUsersIndexes } = require('./features/users/users.repository');

async function startServer() {
  await connectToMongo();
  await ensureUsersIndexes();

  const app = createApp();

  app.listen(env.port, () => {
    console.log(`ProovIt server listening on port ${env.port}`);
  });
}

startServer().catch((error) => {
  console.error('Failed to start ProovIt server.', error);
  process.exit(1);
});
