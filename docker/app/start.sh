#!/usr/bin/env bash
set -euo pipefail

cd /var/www/html

export COMPOSER_PROCESS_TIMEOUT="${COMPOSER_PROCESS_TIMEOUT:-1800}"

if [ ! -f .env ]; then
  cp .env.example .env
fi

if [ ! -f vendor/autoload.php ]; then
  composer install --prefer-dist --no-interaction --no-progress
fi

mkdir -p storage/framework/cache storage/framework/sessions storage/framework/views storage/logs bootstrap/cache
chmod -R 777 storage bootstrap/cache || true

if ! grep -q '^APP_KEY=base64:' .env; then
  php artisan key:generate --force || true
fi

php artisan optimize:clear || true
php artisan serve --host=0.0.0.0 --port=8000
