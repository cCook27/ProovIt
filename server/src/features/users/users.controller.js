const { upsertUserFromAuth } = require('./users.repository');

async function getCurrentUser(req, res, next) {
  try {
    const user = await upsertUserFromAuth(req.auth);

    res.json({
      user,
    });
  } catch (error) {
    next(error);
  }
}

module.exports = {
  getCurrentUser,
};
