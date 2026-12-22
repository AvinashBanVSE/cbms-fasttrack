#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

echo 'PHP syntax lint'
find backend/{app,bootstrap,config,routes,tests} -type f -name '*.php' -print0 \
  | xargs -0 -r -n1 php -l

echo 'Laravel Pint'
backend/vendor/bin/pint --test

echo 'PHPStan'
backend/vendor/bin/phpstan analyse backend/app backend/bootstrap backend/config backend/routes backend/tests --level=5 --autoload-file=backend/vendor/autoload.php --no-progress

echo 'PHPUnit with PCOV application coverage'
mkdir -p backend/storage/framework/coverage
rm -f backend/storage/framework/coverage/clover.xml
(cd backend && php -d pcov.enabled=1 -d pcov.directory=. -d pcov.exclude='~(vendor|storage|tests)~' vendor/bin/phpunit --coverage-clover=storage/framework/coverage/clover.xml)

test -s backend/storage/framework/coverage/clover.xml
echo "Coverage report: backend/storage/framework/coverage/clover.xml"
awk '/<metrics / { print "Coverage metrics: " $0 }' backend/storage/framework/coverage/clover.xml
