<?php
header('Content-Type: text/plain; charset=utf-8');
echo "pod=" . gethostname() . "\n";
echo "version=" . (getenv('APP_VERSION') ?: 'dev') . "\n";
echo "date=" . date('Y-m-d H:i:s T') . "\n";
