<?php
// speaker_web/api/profile.php
// GET            -> return the logged-in staff member's profile
// POST (multipart, field "image") -> upload/replace profile photo
// POST/PUT (JSON or form) -> update firstName / lastName / password

require_once __DIR__ . '/../config/config.php';
require_once __DIR__ . '/../services/response.php';
require_once __DIR__ . '/../services/auth.php';
require_once __DIR__ . '/../services/upload.php';

requireLogin();
$phone  = currentPhone();
$method = $_SERVER['REQUEST_METHOD'];

switch ($method) {
    case 'GET':
        $stmt = $pdo->prepare(
            'SELECT phone, firstName, lastName, createdDateAt, updatedDateAt, staffStatusId, imageFilePath
             FROM staff WHERE phone = ?'
        );
        $stmt->execute([$phone]);
        $profile = $stmt->fetch();

        if (!$profile) {
            sendError('Profile not found.', 404);
        }
        sendSuccess(['profile' => $profile]);
        break;

    case 'POST':
    case 'PUT':
        // Image upload comes in as multipart/form-data via POST.
        if (!empty($_FILES['image'])) {
            try {
                $filename = uploadFile($_FILES['image'], __DIR__ . '/../images/staff_image_file_path');
            } catch (RuntimeException $e) {
                sendError($e->getMessage());
            }

            $imagePath = 'images/staff_image_file_path/' . $filename;
            $stmt = $pdo->prepare('UPDATE staff SET imageFilePath = ? WHERE phone = ?');
            $stmt->execute([$imagePath, $phone]);

            sendSuccess(['imageFilePath' => $imagePath], 'Profile image updated.');
        }

        // Text field updates. PUT bodies arrive as raw JSON; POST can be form or JSON.
        if ($method === 'PUT') {
            $input = json_decode(file_get_contents('php://input'), true) ?? [];
        } else {
            $input = $_POST ?: (json_decode(file_get_contents('php://input'), true) ?? []);
        }

        $fields = [];
        $params = [];

        if (!empty($input['firstName'])) {
            $fields[] = 'firstName = ?';
            $params[] = trim($input['firstName']);
        }
        if (!empty($input['lastName'])) {
            $fields[] = 'lastName = ?';
            $params[] = trim($input['lastName']);
        }
        if (!empty($input['password'])) {
            $fields[] = 'password = ?';
            $params[] = password_hash($input['password'], PASSWORD_DEFAULT);
        }

        if (empty($fields)) {
            sendError('No fields to update.');
        }

        $params[] = $phone;
        $sql  = 'UPDATE staff SET ' . implode(', ', $fields) . ' WHERE phone = ?';
        $stmt = $pdo->prepare($sql);
        $stmt->execute($params);

        sendSuccess([], 'Profile updated successfully.');
        break;

    default:
        sendError('Method not allowed.', 405);
}
