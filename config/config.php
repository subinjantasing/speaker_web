<?php
// speaker_web/config/config.php

// --- CORS ---------------------------------------------------------------
// The Flutter web client runs on a different origin than this API, so
// browsers enforce CORS. We don't rely on cookies for browser auth (see
// the X-Session-Id handling below), so a wildcard origin is fine here —
// there's nothing credentialed being shared cross-site.
header('Access-Control-Allow-Origin: *');
header('Access-Control-Allow-Methods: GET, POST, PUT, PATCH, DELETE, OPTIONS');
header('Access-Control-Allow-Headers: Content-Type, X-Session-Id');

// Preflight requests (sent automatically by browsers before PUT/DELETE/
// custom-header requests) stop here — nothing else needs to run for them.
if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(204);
    exit;
}

// Database credentials
$host     = 'localhost';
$dbname   = 'speaker';
$username = 'root';
$password = '';

try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8mb4", $username, $password);
    // Set PDO error mode to exception
    $pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
    // Fetch results as associative arrays
    $pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
} catch (PDOException $e) {
    // Avoid leaking DB internals in production; kept verbose here for local dev.
    http_response_code(500);
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode(['success' => false, 'message' => 'Database connection failed: ' . $e->getMessage()]);
    exit;
}

// --- Session --------------------------------------------------------------
// Postman and native mobile apps authenticate fine with the normal
// PHPSESSID cookie. Browsers can't be relied on to send a cross-site
// cookie over plain HTTP though (Chrome/Edge require Secure+HTTPS for
// that), so the web client instead sends the session id back as a plain
// header, and we manually resume that exact session before starting it.
$headerSessionId = $_SERVER['HTTP_X_SESSION_ID'] ?? null;
if ($headerSessionId && preg_match('/^[a-zA-Z0-9,\-]{1,128}$/', $headerSessionId)) {
    session_id($headerSessionId);
}

// Start sessions globally (must run before any output)
if (session_status() === PHP_SESSION_NONE) {
    session_start();
}
