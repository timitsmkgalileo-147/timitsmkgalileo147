<?php

/**
 * Legacy-compatible root entry point.
 * Delegates all requests directly to Laravel's public/index.php front controller
 * so bookmarks/requests to /index.php/* or root without mod_rewrite work seamlessly.
 */
require __DIR__ . '/public/index.php';
