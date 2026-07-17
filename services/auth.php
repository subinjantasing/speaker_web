<?php
// speaker_web/services/auth.php
require_once __DIR__ . '/response.php';

/**
 * Blocks the request unless a staff member is logged in.
 */
function requireLogin(): void
{
    if (empty($_SESSION['staff_phone'])) {
        sendError('Unauthorized: please login first.', 401);
    }
}

/**
 * Phone number (primary key) of the currently logged-in staff member.
 */
function currentPhone(): ?string
{
    return $_SESSION['staff_phone'] ?? null;
}
