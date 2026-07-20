const { Type } = require('@sinclair/typebox');
const { Value } = require('@sinclair/typebox/value');

const UserProviderSchema = Type.String({ minLength: 1 });

const UserDocumentSchema = Type.Object({
  firebaseUid: Type.String({ minLength: 1 }),
  email: Type.Optional(Type.String({ format: 'email' })),
  emailVerified: Type.Boolean(),
  displayName: Type.Optional(Type.String()),
  photoUrl: Type.Optional(Type.String()),
  providers: Type.Array(UserProviderSchema),
  createdAt: Type.String({ format: 'date-time' }),
  updatedAt: Type.String({ format: 'date-time' }),
  lastLoginAt: Type.String({ format: 'date-time' }),
});

const UserResponseSchema = Type.Object({
  firebaseUid: Type.String(),
  email: Type.Optional(Type.String()),
  emailVerified: Type.Boolean(),
  displayName: Type.Optional(Type.String()),
  photoUrl: Type.Optional(Type.String()),
  providers: Type.Array(UserProviderSchema),
  createdAt: Type.String(),
  updatedAt: Type.String(),
  lastLoginAt: Type.String(),
});

function assertUserDocument(value) {
  if (!Value.Check(UserDocumentSchema, value)) {
    throw new Error('User document does not match the expected schema.');
  }
}

module.exports = {
  UserDocumentSchema,
  UserResponseSchema,
  assertUserDocument,
};
