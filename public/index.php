<?php
// ============================================
// PIUL CELL — Front Controller
// ============================================
declare(strict_types=1);

define('BASE_PATH', dirname(__DIR__));
define('APP_PATH', BASE_PATH . '/app');

// Static files (/assets, /uploads) live outside /public.
// Under Apache (Laragon virtual host piulcell.test) serve them from here.
$__uri = parse_url($_SERVER['REQUEST_URI'] ?? '/', PHP_URL_PATH);
if (preg_match('#^/(assets|uploads)/#', (string)$__uri, $__m)) {
    $__root = realpath(BASE_PATH . '/' . $__m[1]);
    $__file = realpath(BASE_PATH . rawurldecode($__uri));
    if ($__root && $__file && strpos($__file, $__root . DIRECTORY_SEPARATOR) === 0 && is_file($__file)) {
        $__mimes = [
            'css'=>'text/css','js'=>'application/javascript','json'=>'application/json',
            'png'=>'image/png','jpg'=>'image/jpeg','jpeg'=>'image/jpeg','gif'=>'image/gif',
            'svg'=>'image/svg+xml','webp'=>'image/webp','ico'=>'image/x-icon',
            'pdf'=>'application/pdf','woff'=>'font/woff','woff2'=>'font/woff2',
        ];
        $__ext = strtolower(pathinfo($__file, PATHINFO_EXTENSION));
        if (!isset($__mimes[$__ext])) { http_response_code(403); exit; }
        header('Content-Type: ' . $__mimes[$__ext]);
        header('Content-Length: ' . filesize($__file));
        header('Cache-Control: public, max-age=86400');
        readfile($__file);
        exit;
    }
    http_response_code(404);
    exit;
}

// Sessions
ini_set('session.save_path', BASE_PATH . '/storage/sessions');
ini_set('session.gc_maxlifetime', '86400');
session_start();

// Error reporting
error_reporting(E_ALL & ~E_DEPRECATED & ~E_NOTICE);
ini_set('display_errors', '0');
ini_set('log_errors', '1');
ini_set('error_log', BASE_PATH . '/logs/php-error.log');

// Autoload core classes
spl_autoload_register(function ($class) {
    $paths = [
        APP_PATH . '/Core/' . $class . '.php',
        APP_PATH . '/Controllers/' . str_replace('\\', '/', $class) . '.php',
        APP_PATH . '/Models/' . $class . '.php',
    ];
    foreach ($paths as $p) {
        if (file_exists($p)) { require $p; return; }
    }
});

require APP_PATH . '/Core/helpers.php';
require APP_PATH . '/Core/Database.php';
require APP_PATH . '/Core/Controller.php';
require APP_PATH . '/Core/Router.php';

// Bring all admin/owner controllers in one shot - load Core first (defines AdminBaseController)
foreach (glob(APP_PATH . '/Controllers/*.php') as $f) require_once $f;
require_once APP_PATH . '/Controllers/Admin/AdminCore.php';
foreach (glob(APP_PATH . '/Controllers/Admin/*.php') as $f) require_once $f;
foreach (glob(APP_PATH . '/Controllers/Owner/*.php') as $f) require_once $f;

require APP_PATH . '/routes.php';

$router->dispatch();
