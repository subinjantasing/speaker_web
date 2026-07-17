# speaker_web — backend (PHP + MySQL/PDO)

Matches the folder layout you gave:

```
speaker_web/
├── api/
│   ├── login.php
│   ├── logout.php
│   ├── session_check.php
│   ├── profile.php
│   └── announce.php
├── config/
│   └── config.php        (renamed from cong.php — see note below)
├── images/
│   ├── announce_attach_file/
│   └── staff_image_file_path/
├── scripts/
│   └── create_staff.php
└── services/
    ├── response.php
    ├── auth.php
    └── upload.php
```

## Setup

1. Import the SQL dump into MySQL (creates the `speaker` database).
2. Put this `speaker_web` folder in `C:\laragon\www\speaker_web`.
3. `config/config.php` connects as `root` / empty password to `localhost` —
   adjust if your Laragon setup differs.
4. **Important:** the SQL dump only creates the schema; the `staff` table
   starts empty. Passwords are stored with PHP's `password_hash()`, so you
   can't just `INSERT` a plain-text password via SQL. Create your first
   login from the command line:

   ```
   php scripts/create_staff.php 0812345678 Somchai Jaidee MyP@ssw0rd
   ```

   Re-running it with the same phone number updates that account (handy for
   resetting a forgotten password).

5. Note: I renamed `config/cong.php` → `config/config.php` (typo in the
   filename you pasted) and required it from that path everywhere. If you'd
   rather keep the old filename, just rename the file back — no other code
   changes needed.

## Auth model

Session-based (`session_start()` runs in `config.php`). `login.php` sets
`$_SESSION['staff_phone']`; every protected endpoint calls `requireLogin()`
from `services/auth.php`, which checks that session key and returns
`401 Unauthorized` JSON if missing.

## Endpoints

All responses are JSON: `{"success": true/false, "message": "...", ...}`.

### `POST /api/login.php`
Body (JSON or form): `phone`, `password`.
Sets the session on success, returns the staff record (no password).

### `POST /api/logout.php`
Destroys the session.

### `GET /api/session_check.php`
Returns `{"loggedIn": true/false}` — useful for a front-end route guard.

### `GET/POST/PUT /api/profile.php` *(requires login)*
- `GET` — the logged-in staff member's own profile.
- `POST` multipart with field `image` — replaces the profile photo, saved
  under `images/staff_image_file_path/`.
- `POST`/`PUT` with `firstName`, `lastName`, and/or `password` — updates
  only the fields you send. `password` is re-hashed automatically.

### `/api/announce.php` *(requires login)* — CRUD for `announce_title`
- `GET ?id=5` — one announcement, joined with the author's name and status
  label, plus its list of attachments.
- `GET ?page=1&perPage=10&status=1&keyword=foo` — paginated list, both
  filters optional.
- `POST` multipart: `announceTitle`, `announceContents`, plus optional
  `attachments[]` files — creates the announcement (owned by the logged-in
  staff member) and stores any attachments in
  `images/announce_attach_file/`, with rows written to
  `announce_attach_file`.
- `PUT ?id=5` (JSON body): any of `announceTitle`, `announceContents`,
  `announceStatusId` — updates the row. Only the owner (`phone` matches the
  session) can update it.
- `DELETE ?id=5` — soft delete: sets `announceStatusId = 0` (matches the
  "ยกเลิกประกาศ" status row already in your seed data) rather than removing
  the row, so history/attachments are preserved. Owner-only, same as above.

## Notes / things you may want to extend

- There's no staff self-registration endpoint on purpose — only
  `scripts/create_staff.php` can create staff, so account creation stays an
  admin/CLI action. Say the word if you'd like an authenticated
  "admin creates staff" API endpoint instead.
- File uploads are capped at 10MB and restricted to
  `jpg/jpeg/png/gif/pdf/doc/docx` in `services/upload.php` — easy to loosen
  per-endpoint if you need other types.
- CORS headers aren't set, since this assumes the front-end is served from
  the same Laragon vhost. Add headers in `config.php` if you split the
  front-end onto another origin.
"# speaker_web" 
"# speaker_web" 
