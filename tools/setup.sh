#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
php -r 'exit(PHP_MAJOR_VERSION === 8 && PHP_MINOR_VERSION === 4 ? 0 : 1);' || { echo 'PHP 8.4 required' >&2; exit 1; }
composer --working-dir=backend validate --no-check-publish
composer --working-dir=backend install --prefer-dist --no-interaction --no-progress --no-scripts --no-plugins
bash tools/check.sh
