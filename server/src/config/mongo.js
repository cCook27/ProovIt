const { MongoClient } = require('mongodb');

const { env } = require('./env');

let client;
let db;

async function connectToMongo() {
  if (db) {
    return db;
  }

  client = new MongoClient(env.mongoUri);
  await client.connect();
  db = client.db(env.mongoDbName);

  return db;
}

function getDb() {
  if (!db) {
    throw new Error('MongoDB has not been connected yet.');
  }

  return db;
}

async function closeMongoConnection() {
  if (!client) {
    return;
  }

  await client.close();
  client = undefined;
  db = undefined;
}

module.exports = {
  closeMongoConnection,
  connectToMongo,
  getDb,
};
