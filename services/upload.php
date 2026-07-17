<?php
// speaker_web/services/upload.php
// Handles moving an uploaded file into one of the /images subfolders
// and returns the generated filename (caller decides how to store the path).

function uploadFile(array $file, string $targetDir, array $allowedExt = ['jpg', 'jpeg', 'png', 'gif', 'pdf', 'doc', 'docx']): string
{
    if (!isset($file['error']) || is_array($file['error'])) {
        throw new RuntimeException('Invalid file upload parameters.');
    }

    if ($file['error'] !== UPLOAD_ERR_OK) {
        throw new RuntimeException('Upload failed with error code: ' . $file['error']);
    }

    if ($file['size'] > 10 * 1024 * 1024) { // 10 MB
        throw new RuntimeException('File is too large (max 10MB).');
    }

    $ext = strtolower(pathinfo($file['name'], PATHINFO_EXTENSION));
    if (!in_array($ext, $allowedExt, true)) {
        throw new RuntimeException('File type ".' . $ext . '" is not allowed.');
    }

    if (!is_dir($targetDir)) {
        mkdir($targetDir, 0755, true);
    }

    $filename    = uniqid('f_', true) . '.' . $ext;
    $destination = rtrim($targetDir, '/\\') . DIRECTORY_SEPARATOR . $filename;

    if (!move_uploaded_file($file['tmp_name'], $destination)) {
        throw new RuntimeException('Failed to save uploaded file.');
    }

    return $filename;
}

/**
 * Normalizes a multi-file <input type="file" name="attachments[]"> upload
 * ($_FILES['attachments']) into a flat list of single-file arrays,
 * skipping empty slots.
 */
function normalizeFilesArray(array $filesField): array
{
    $normalized = [];

    if (is_array($filesField['name'])) {
        foreach ($filesField['name'] as $i => $name) {
            if ($filesField['error'][$i] === UPLOAD_ERR_NO_FILE) {
                continue;
            }
            $normalized[] = [
                'name'     => $filesField['name'][$i],
                'type'     => $filesField['type'][$i],
                'tmp_name' => $filesField['tmp_name'][$i],
                'error'    => $filesField['error'][$i],
                'size'     => $filesField['size'][$i],
            ];
        }
    } elseif ($filesField['error'] !== UPLOAD_ERR_NO_FILE) {
        $normalized[] = $filesField;
    }

    return $normalized;
}
