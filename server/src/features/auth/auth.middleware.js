const { getFirebaseAdminAuth } = require('../../config/firebase-admin');

async function requireAuth(req, _res, next) {
  try {
    const authorization = req.headers.authorization;

    if (!authorization || !authorization.startsWith('Bearer ')) {
      const error = new Error('Missing or invalid authorization header.');
      error.statusCode = 401;
      throw error;
    }

    const idToken = authorization.replace('Bearer ', '').trim();
    const decodedToken = await getFirebaseAdminAuth().verifyIdToken(idToken);

    req.auth = decodedToken;
    next();
  } catch (error) {
    error.statusCode = error.statusCode || 401;
    next(error);
  }
}

module.exports = {
  requireAuth,
};
