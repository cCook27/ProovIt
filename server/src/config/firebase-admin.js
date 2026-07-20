const { applicationDefault, getApps, initializeApp } = require('firebase-admin/app');
const { getAuth } = require('firebase-admin/auth');

const { env } = require('./env');

function getFirebaseAdminAuth() {
  if (!getApps().length) {
    initializeApp({
      credential: applicationDefault(),
      projectId: env.firebaseProjectId,
    });
  }

  return getAuth();
}

module.exports = {
  getFirebaseAdminAuth,
};
