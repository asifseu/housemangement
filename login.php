<?php
session_start();
if (!empty($_SESSION['admin_id'])) {
    header('Location: admin/index.php');
    exit;
}

// Check if installed
if (!file_exists(__DIR__ . '/config/database.php')) {
    header('Location: install.php');
    exit;
}

require_once __DIR__ . '/includes/functions.php';
$error = '';

if ($_SERVER['REQUEST_METHOD'] === 'POST') {
    verify_csrf();
    $username = trim($_POST['username'] ?? '');
    $password = $_POST['password'] ?? '';

    if (empty($username) || empty($password)) {
        $error = 'ইউজারনেম ও পাসওয়ার্ড দিন।';
    } else {
        $pdo = getDB();
        $stmt = $pdo->prepare("SELECT * FROM admins WHERE username = ? LIMIT 1");
        $stmt->execute([$username]);
        $admin = $stmt->fetch();

        if ($admin && password_verify($password, $admin['password'])) {
            session_regenerate_id(true);
            $_SESSION['admin_id'] = $admin['id'];
            $_SESSION['admin_name'] = $admin['full_name'];
            $_SESSION['admin_username'] = $admin['username'];
            header('Location: admin/index.php');
            exit;
        } else {
            $error = 'ইউজারনেম বা পাসওয়ার্ড ভুল।';
        }
    }
}
$settings = [];
try { $settings = get_settings(); } catch (Exception $e) {}
?>
<!DOCTYPE html>
<html lang="bn">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta name="theme-color" content="#1e40af">
    <title>লগইন - House Rent Manager</title>
    <link rel="manifest" href="assets/manifest.json">
    <style>
        * { box-sizing: border-box; margin: 0; padding: 0; }
        body {
            font-family: -apple-system, BlinkMacSystemFont, 'Segoe UI', Roboto, sans-serif;
            background: linear-gradient(135deg, #1e40af 0%, #3b82f6 100%);
            min-height: 100vh; display: flex; align-items: center; justify-content: center;
            padding: 20px;
        }
        .login-card {
            background: #fff; border-radius: 20px; padding: 36px 28px;
            width: 100%; max-width: 380px; box-shadow: 0 20px 60px rgba(0,0,0,0.2);
        }
        .logo { text-align: center; margin-bottom: 24px; }
        .logo span { font-size: 3rem; }
        .logo h1 { font-size: 1.3rem; color: #1e293b; margin-top: 8px; }
        .logo p { color: #64748b; font-size: 0.85rem; }
        .form-group { margin-bottom: 16px; }
        label { display: block; font-weight: 600; margin-bottom: 6px; font-size: 0.9rem; color: #334155; }
        input {
            width: 100%; padding: 13px 16px; border: 1.5px solid #e2e8f0;
            border-radius: 12px; font-size: 1rem;
        }
        input:focus { outline: none; border-color: #3b82f6; }
        .btn {
            width: 100%; padding: 14px; background: #1e40af; color: #fff;
            border: none; border-radius: 12px; font-size: 1rem; font-weight: 600;
            cursor: pointer; margin-top: 8px;
        }
        .btn:hover { background: #1e3a8a; }
        .error {
            background: #fef2f2; color: #b91c1c; padding: 12px; border-radius: 10px;
            margin-bottom: 16px; font-size: 0.9rem; text-align: center;
        }
    </style>
</head>
<body>
<div class="login-card">
    <div class="logo">
        <span>🏠</span>
        <h1><?= e($settings['building_name'] ?? 'House Rent Manager') ?></h1>
        <p>অ্যাডমিন লগইন</p>
    </div>
    <?php if ($error): ?><div class="error"><?= e($error) ?></div><?php endif; ?>
    <form method="post">
        <?= csrf_field() ?>
        <div class="form-group">
            <label>ইউজারনেম</label>
            <input type="text" name="username" required autofocus autocomplete="username">
        </div>
        <div class="form-group">
            <label>পাসওয়ার্ড</label>
            <input type="password" name="password" required autocomplete="current-password">
        </div>
        <button type="submit" class="btn">লগইন করুন</button>
    </form>
</div>
<script>
if ('serviceWorker' in navigator) {
    navigator.serviceWorker.register('sw.js').catch(() => {});
}
</script>
</body>
</html>
