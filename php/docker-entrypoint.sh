#!/bin/sh
mkdir -p /var/www/data/uploads /var/www/data/sessions
cp -rn /opt/seed-uploads/. /var/www/data/uploads/ 2>/dev/null
chown -R www-data:www-data /var/www/data

exec docker-php-entrypoint "$@"
