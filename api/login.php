<?php
// speaker_web/api/login.php
// POST { "phone": "0812345678", "password": "secret" }

require_once __DIR__ . '/../config/config.php';
require_once __DIR__ . '/../services/response.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    sendError('Method not allowed.', 405);
}

// Accept both JSON body and classic form posts.
$raw   = file_get_contents('php://input');
$input = json_decode($raw, true);
if (!is_array($input)) {
    $input = $_POST;
}

$phone    = trim($input['phone'] ?? '');
$password = (string)($input['password'] ?? '');

if ($phone === '' || $password === '') {
    sendError('Phone and password are required.');
}

$stmt = $pdo->prepare(
    'SELECT phone, firstName, lastName, password, staffStatusId, imageFilePath
     FROM staff WHERE phone = ?'
);
$stmt->execute([$phone]);
$staff = $stmt->fetch();

if (!$staff || !password_verify($password, $staff['password'])) {
    sendError('Invalid phone number or password.', 401);
}

if ((int)$staff['staffStatusId'] !== 1) {
    sendError('This account has been disabled.', 403);
}

session_regenerate_id(true);
$_SESSION['staff_phone'] = $staff['phone'];
$_SESSION['staff_name']  = $staff['firstName'] . ' ' . $staff['lastName'];

unset($staff['password']);

// sessionId lets clients that can't rely on cookies (browsers, cross-site)
// reattach this exact session via the X-Session-Id header on later
// requests. Cookie-based clients (Postman, native apps) can ignore it.
sendSuccess(['staff' => $staff, 'sessionId' => session_id()], 'Login successful.');
