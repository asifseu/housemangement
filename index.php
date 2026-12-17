<?php
// Root redirect
if (file_exists(__DIR__ . '/config/database.php')) {
    header('Location: login.php');
} else {
    header('Location: install.php');
}
exit;
