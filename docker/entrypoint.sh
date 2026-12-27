#!/bin/sh
set -e
cd /var/www/html

# Database migrations and cache cleaning of the new version (binary/install).
# MIGRATE_ON_START=false when another process migrates (several replicas, a job...).
if [ "${MIGRATE_ON_START:-true}" = "true" ]; then
    su -s /bin/sh www-data -c "php binary/install"
fi

php-fpm -D
exec nginx -g 'daemon off;'
