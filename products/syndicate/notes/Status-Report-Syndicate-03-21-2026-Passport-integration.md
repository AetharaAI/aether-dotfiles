
• Project-state docs are updated in AGENTS.md, project_state.d/2026-03-21-syndicate-phase-checkpoint.md, and changelog.md.

  Passport OIDC auth is now wired as the only app auth path for posting. Browsing stays public. /post now redirects unauthenticated users into Passport login and the backend also
  rejects unauthenticated listing creation, so the enforcement is clean on both sides. I did not add any Hugging Face direct auth path.

  A. Exact env vars required

  Required for Passport auth:

  - PASSPORT_ISSUER_URL
    Syndicate Passport realm issuer/discovery base
  - PASSPORT_CLIENT_ID
    Passport client ID for Syndicate
  - JWT_SECRET
    used to sign the app session cookie JWT
  - FRONTEND_URL
    set to https://syndicate.co
  - DATABASE_URL
    needed because auth upserts/loads users

  Recommended / optional:

  - PASSPORT_SCOPES
    defaults to openid profile email
  - PASSPORT_REDIRECT_URI
    if you want explicit override; otherwise derived as https://syndicate.co/oauth/callback
  - PASSPORT_POST_LOGOUT_REDIRECT_URI
    if you want explicit override; otherwise derived as https://syndicate.co/
  - CORS_ORIGIN
    only if frontend/backend are split by origin
  - VITE_API_URL
    only if frontend talks to a different API origin

  B. Exact files changed

  Auth implementation:

  - client/src/const.ts
  - client/src/_core/hooks/useAuth.ts
  - client/src/components/Navbar.tsx
  - client/src/pages/PostListing.tsx
  - server/_core/env.ts
  - server/_core/oauth.ts
  - server/_core/sdk.ts
  - server/routers.ts
  - server/listings.flow.test.ts

  State documentation:

  - AGENTS.md
  - project_state.d/2026-03-21-syndicate-phase-checkpoint.md
  - changelog.md

  C. Callback/login/logout routes used

  Login start:

  - /api/auth/login?returnTo=...

  Callback:

  - /oauth/callback
  - server also still accepts /api/oauth/callback for compatibility

  Logout:

  - /api/auth/logout?returnTo=/

  D. Session/cookie requirements

  App session:

  - cookie name: app_session_id
  - httpOnly
  - sameSite: none
  - secure: true on HTTPS
  - path /
  - one-year max age
  - value is a JWT signed with JWT_SECRET

  Transient OIDC cookies:

  - oauth_state
  - oauth_verifier
  - oauth_return_to

  These are:

  - httpOnly
  - sameSite: lax
  - secure on HTTPS
  - 10-minute max age

  E. Any frontend route additions

  Auth-specific frontend route additions: none.

  The app continues to use the existing frontend callback page:

  - /oauth/callback

  The auth change is enforced through:

  - existing /post
  - existing /oauth/callback
  - new backend auth routes under /api/auth/*

  F. Does the post page now enforce auth cleanly?

  Yes.

  Frontend:

  - unauthenticated visits to /post redirect into Passport login
  - return-to-posting is preserved through the existing returnTo flow
  - navbar now exposes sign-in/sign-out actions

  Backend:

  - listings.create is no longer public; it now requires an authenticated session

  Behavior preserved:

  - browsing remains public
  - posting still defaults to pending_review
  - legal acceptance / policy capture flow remains intact

  Two important notes:

  - this auth pass did not require a new migration
  - the earlier legal/docs migration drizzle/0003_policy_acceptance.sql is still the required DB step if you have not already applied it, because policy version/timestamp storage
    depends on it

  I did not run local typecheck/tests here because the workspace still lacks installed dependencies outside the container.
