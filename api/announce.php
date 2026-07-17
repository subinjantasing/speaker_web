<?php
// speaker_web/api/announce.php
// GET    ?id=1              -> one announcement + its attachments (public, no login required)
// GET    ?page=&perPage=&status=&keyword=  -> paginated list (public, no login required)
// POST   (multipart: announceTitle, announceContents, attachments[]) -> create (login required)
// PUT    ?id=1  (JSON: announceTitle, announceContents, announceStatusId) -> update (login required)
// DELETE ?id=1               -> soft-cancel (login required)

require_once __DIR__ . '/../config/config.php';
require_once __DIR__ . '/../services/response.php';
require_once __DIR__ . '/../services/auth.php';
require_once __DIR__ . '/../services/upload.php';

$method = $_SERVER['REQUEST_METHOD'];

// Announcements are a public bulletin board — anyone can read them without
// logging in. Only creating/editing/cancelling requires an authenticated
// staff session.
if (in_array($method, ['POST', 'PUT', 'PATCH', 'DELETE'], true)) {
    requireLogin();
}
$phone = currentPhone(); // null for anonymous GET requests — fine, GET never uses it

switch ($method) {

    case 'GET':
        if (!empty($_GET['id'])) {
            $id = (int)$_GET['id'];

            $stmt = $pdo->prepare(
                'SELECT a.announceId, a.announceTitle, a.phone, a.announceContents,
                        a.announceCratedDate, a.announceStatusId,
                        s.firstName, s.lastName, st.announceStatusDescription
                 FROM announce_title a
                 JOIN staff s ON s.phone = a.phone
                 JOIN announce_status st ON st.announceStatusId = a.announceStatusId
                 WHERE a.announceId = ?'
            );
            $stmt->execute([$id]);
            $announce = $stmt->fetch();

            if (!$announce) {
                sendError('Announcement not found.', 404);
            }

            $attachStmt = $pdo->prepare('SELECT attachFilePath FROM announce_attach_file WHERE announceId = ?');
            $attachStmt->execute([$id]);
            $announce['attachments'] = $attachStmt->fetchAll(PDO::FETCH_COLUMN);

            sendSuccess(['announce' => $announce]);
        }

        // List with simple filtering + pagination
        $page    = max(1, (int)($_GET['page'] ?? 1));
        $perPage = min(50, max(1, (int)($_GET['perPage'] ?? 10)));
        $offset  = ($page - 1) * $perPage;

        $where  = '1=1';
        $params = [];

        if (isset($_GET['status']) && $_GET['status'] !== '') {
            $where .= ' AND a.announceStatusId = ?';
            $params[] = (int)$_GET['status'];
        }
        if (!empty($_GET['keyword'])) {
            $where .= ' AND a.announceTitle LIKE ?';
            $params[] = '%' . $_GET['keyword'] . '%';
        }

        $countStmt = $pdo->prepare("SELECT COUNT(*) FROM announce_title a WHERE $where");
        $countStmt->execute($params);
        $total = (int)$countStmt->fetchColumn();

        $stmt = $pdo->prepare(
            "SELECT a.announceId, a.announceTitle, a.phone, a.announceCratedDate, a.announceStatusId,
                    CASE WHEN CHAR_LENGTH(a.announceContents) > 200
                         THEN CONCAT(LEFT(a.announceContents, 200), '…')
                         ELSE a.announceContents
                    END AS announceContents,
                    s.firstName, s.lastName, st.announceStatusDescription
             FROM announce_title a
             JOIN staff s ON s.phone = a.phone
             JOIN announce_status st ON st.announceStatusId = a.announceStatusId
             WHERE $where
             ORDER BY a.announceCratedDate DESC
             LIMIT $perPage OFFSET $offset"
        );
        $stmt->execute($params);
        $list = $stmt->fetchAll();

        sendSuccess([
            'announces'  => $list,
            'pagination' => [
                'page'       => $page,
                'perPage'    => $perPage,
                'total'      => $total,
                'totalPages' => (int)ceil($total / $perPage),
            ],
        ]);
        break;

    case 'POST':
        $title    = trim($_POST['announceTitle'] ?? '');
        $contents = trim($_POST['announceContents'] ?? '');

        if ($title === '' || $contents === '') {
            sendError('Title and contents are required.');
        }

        $stmt = $pdo->prepare(
            'INSERT INTO announce_title (announceTitle, phone, announceContents, announceStatusId)
             VALUES (?, ?, ?, 1)'
        );
        $stmt->execute([$title, $phone, $contents]);
        $announceId = (int)$pdo->lastInsertId();

        $attached = [];
        if (!empty($_FILES['attachments'])) {
            $insertAttach = $pdo->prepare(
                'INSERT INTO announce_attach_file (announceId, attachFilePath) VALUES (?, ?)'
            );
            foreach (normalizeFilesArray($_FILES['attachments']) as $file) {
                try {
                    $filename = uploadFile($file, __DIR__ . '/../images/announce_attach_file');
                    $path = 'images/announce_attach_file/' . $filename;
                    $insertAttach->execute([$announceId, $path]);
                    $attached[] = $path;
                } catch (RuntimeException $e) {
                    // Skip files that fail validation/upload, keep processing the rest.
                    continue;
                }
            }
        }

        sendSuccess(['announceId' => $announceId, 'attachments' => $attached], 'Announcement created.', 201);
        break;

    case 'PUT':
    case 'PATCH':
        $rawBody = file_get_contents('php://input'); // read the stream exactly once
        $jsonBody = json_decode($rawBody, true);
        if (is_array($jsonBody)) {
            $input = $jsonBody;
        } else {
            parse_str($rawBody, $bodyFromUrlEncoded);
            $input = $bodyFromUrlEncoded;
        }

        $id = (int)($_GET['id'] ?? $input['id'] ?? 0);
        if (!$id) {
            sendError('Announcement id is required.');
        }

        $stmt = $pdo->prepare('SELECT phone FROM announce_title WHERE announceId = ?');
        $stmt->execute([$id]);
        $existing = $stmt->fetch();

        if (!$existing) {
            sendError('Announcement not found.', 404);
        }
        if ($existing['phone'] !== $phone) {
            sendError('Forbidden: you are not the owner of this announcement.', 403);
        }

        $fields = [];
        $params = [];

        if (!empty($input['announceTitle'])) {
            $fields[] = 'announceTitle = ?';
            $params[] = trim($input['announceTitle']);
        }
        if (!empty($input['announceContents'])) {
            $fields[] = 'announceContents = ?';
            $params[] = trim($input['announceContents']);
        }
        if (isset($input['announceStatusId']) && $input['announceStatusId'] !== '') {
            $fields[] = 'announceStatusId = ?';
            $params[] = (int)$input['announceStatusId'];
        }

        if (empty($fields)) {
            sendError('No fields to update.');
        }

        $params[] = $id;
        $sql  = 'UPDATE announce_title SET ' . implode(', ', $fields) . ' WHERE announceId = ?';
        $stmt = $pdo->prepare($sql);
        $stmt->execute($params);

        sendSuccess([], 'Announcement updated.');
        break;

    case 'DELETE':
        $id = (int)($_GET['id'] ?? 0);
        if (!$id) {
            sendError('Announcement id is required.');
        }

        $stmt = $pdo->prepare('SELECT phone FROM announce_title WHERE announceId = ?');
        $stmt->execute([$id]);
        $existing = $stmt->fetch();

        if (!$existing) {
            sendError('Announcement not found.', 404);
        }
        if ($existing['phone'] !== $phone) {
            sendError('Forbidden: you are not the owner of this announcement.', 403);
        }

        // Soft delete: table has a status flag, so we cancel rather than DELETE the row.
        $stmt = $pdo->prepare('UPDATE announce_title SET announceStatusId = 0 WHERE announceId = ?');
        $stmt->execute([$id]);

        sendSuccess([], 'Announcement cancelled.');
        break;

    default:
        sendError('Method not allowed.', 405);
}
