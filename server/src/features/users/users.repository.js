const { getDb } = require('../../config/mongo');
const { assertUserDocument } = require('./users.schema');

const USERS_COLLECTION = 'users';

async function ensureUsersIndexes() {
  const usersCollection = getDb().collection(USERS_COLLECTION);

  await usersCollection.createIndex({ firebaseUid: 1 }, { unique: true });
  await usersCollection.createIndex({ email: 1 }, { sparse: true });
}

function mapUserDocument(document) {
  if (!document) {
    return null;
  }

  return {
    firebaseUid: document.firebaseUid,
    email: document.email,
    emailVerified: document.emailVerified,
    displayName: document.displayName,
    photoUrl: document.photoUrl,
    providers: document.providers,
    createdAt: document.createdAt,
    updatedAt: document.updatedAt,
    lastLoginAt: document.lastLoginAt,
  };
}

async function upsertUserFromAuth(decodedToken) {
  const usersCollection = getDb().collection(USERS_COLLECTION);
  const now = new Date().toISOString();
  const nextUser = {
    firebaseUid: decodedToken.uid,
    email: decodedToken.email,
    emailVerified: Boolean(decodedToken.email_verified),
    displayName: decodedToken.name,
    photoUrl: decodedToken.picture,
    providers: Array.isArray(decodedToken.firebase?.sign_in_provider)
      ? decodedToken.firebase.sign_in_provider
      : [decodedToken.firebase?.sign_in_provider].filter(Boolean),
    createdAt: now,
    updatedAt: now,
    lastLoginAt: now,
  };

  assertUserDocument(nextUser);

  await usersCollection.updateOne(
    { firebaseUid: decodedToken.uid },
    {
      $set: {
        email: nextUser.email,
        emailVerified: nextUser.emailVerified,
        displayName: nextUser.displayName,
        photoUrl: nextUser.photoUrl,
        providers: nextUser.providers,
        updatedAt: nextUser.updatedAt,
        lastLoginAt: nextUser.lastLoginAt,
      },
      $setOnInsert: {
        firebaseUid: nextUser.firebaseUid,
        createdAt: nextUser.createdAt,
      },
    },
    { upsert: true },
  );

  const user = await usersCollection.findOne({ firebaseUid: decodedToken.uid });

  return mapUserDocument(user);
}

module.exports = {
  ensureUsersIndexes,
  upsertUserFromAuth,
};
