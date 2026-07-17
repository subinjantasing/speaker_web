<?php
// speaker_web/api/session_check.php
// GET -> tells the front-end whether a session is currently authenticated.

require_once __DIR__ . '/../config/config.php';
require_once __DIR__ . '/../services/response.php';

if (!empty($_SESSION['staff_phone'])) {
    sendSuccess([
        'loggedIn' => true,
        'phone'    => $_SESSION['staff_phone'],
        'name'     => $_SESSION['staff_name'] ?? null,
    ]);
}

sendSuccess(['loggedIn' => false]);
