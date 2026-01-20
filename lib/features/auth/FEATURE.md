# Feature: Authentication

## Overview
User authentication using Google Sign-In and Backend JWT validation.

## User Stories
- As a user, I want to sign in with my Google account so I can access the app.
- As a developer, I want to use a dev-login to test without Google Auth.

## API Endpoints Used
- `POST /auth/google` - Authenticate with Google ID Token.
- `POST /auth/dev-login` - Dev login (debug only).
- `GET /users/me` - Get current user profile.

## Models Required
- `UserModel`: id, email, username, displayName, profilePictureUrl.
- `AuthResponse`: accessToken, user.

## Screens
1. `LoginScreen` - Display Google Sign-In button.

## Widgets (Reusable)
- `GoogleSignButton` (maybe)

## State Management
- `AuthController` - Manages login state, current user, and token persistence.

## Dependencies
- `google_sign_in`
- `firebase_auth`
- `api_service`
- `shared_preferences`
