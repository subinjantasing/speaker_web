<?php
// speaker_web/scripts/create_staff.php
// Run from the command line to create/reset a staff login, e.g.:
//   php scripts/create_staff.php 0812345678 Somchai Jaidee MyP@ssw0rd
//
// The seed .sql file only creates the schema (staff table is empty), and
// password_hash() must run in PHP, so this script is the easiest way to
// get a first account you can log in with.

if (php_sapi_name() !== 'cli') {
    die("This script must be run from the command line.\n");
}

require __DIR__ . '/../config/config.php';

[$script, $phone, $firstName, $lastName, $password] = array_pad($argv, 5, null);

if (!$phone || !$firstName || !$lastName || !$password) {
    die("Usage: php create_staff.php <phone> <firstName> <lastName> <password>\n");
}

$hash = password_hash($password, PASSWORD_DEFAULT);

$stmt = $pdo->prepare(
    'INSERT INTO staff (phone, firstName, lastName, password, staffStatusId)
     VALUES (?, ?, ?, ?, 1)
     ON DUPLICATE KEY UPDATE firstName = VALUES(firstName), lastName = VALUES(lastName),
                              password = VALUES(password), staffStatusId = 1'
);
$stmt->execute([$phone, $firstName, $lastName, $hash]);

echo "Staff account ready: $phone / $firstName $lastName\n";
