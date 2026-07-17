<?php
// speaker_web/services/response.php
// Small helpers so every endpoint returns JSON in the same shape.

function sendJson($data, int $status = 200): void
{
    http_response_code($status);
    header('Content-Type: application/json; charset=utf-8');
    echo json_encode($data, JSON_UNESCAPED_UNICODE | JSON_UNESCAPED_SLASHES);
    exit;
}

function sendError(string $message, int $status = 400): void
{
    sendJson(['success' => false, 'message' => $message], $status);
}

function sendSuccess(array $data = [], string $message = 'OK', int $status = 200): void
{
    sendJson(array_merge(['success' => true, 'message' => $message], $data), $status);
}
