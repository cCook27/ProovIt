# ProovIt Server

Express starter for the ProovIt API.

## Structure

- `src/app.js` Express app composition
- `src/server.js` server bootstrap
- `src/config/` environment and configuration
- `src/features/` feature modules for auth and users
- `src/routes/` route modules
- `src/middlewares/` error and 404 middleware

## Commands

```bash
npm install
npm run dev
```

## Environment

Copy `.env.example` to `.env` and adjust values as needed.

For Firebase token verification in local development, provide application
default credentials, usually by setting `GOOGLE_APPLICATION_CREDENTIALS` to a
Firebase service account JSON file.

## Endpoints

- `GET /`
- `GET /api/health`
- `GET /api/me` (requires `Authorization: Bearer <firebase-id-token>`)
