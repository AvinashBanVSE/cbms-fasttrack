#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
php -r 'require "backend/vendor/autoload.php"; echo PHP_VERSION," Laravel ", Illuminate\Foundation\Application::VERSION,PHP_EOL; exit(PHP_MAJOR_VERSION===8 && PHP_MINOR_VERSION===4 && extension_loaded("pdo_pgsql") && extension_loaded("pcov") && str_starts_with(Illuminate\Foundation\Application::VERSION,"13.") ? 0 : 1);'
composer --version | grep -E 'Composer version 2\.'
composer --working-dir=backend check-platform-reqs
export PATH="/usr/lib/postgresql/17/bin:$PATH"
postgres --version | grep -E 'PostgreSQL\) 17\.'
tmp=$(mktemp -d)
as_pg=()
if [[ $EUID == 0 ]]; then
  chown postgres "$tmp"
  as_pg=(runuser -u postgres --)
fi
run_pg() { "${as_pg[@]}" "$@"; }
cleanup() {
  run_pg pg_ctl -D "$tmp/data" -m fast -w stop >/dev/null 2>&1 || true
  rm -rf -- "$tmp"
}
trap cleanup EXIT
run_pg initdb -D "$tmp/data" -A trust -U postgres --no-locale -E UTF8 >/dev/null
run_pg pg_ctl -D "$tmp/data" -o "-k $tmp -c listen_addresses='' " -l "$tmp/log" -w start
run_pg psql -X -h "$tmp" -U postgres -d postgres -v ON_ERROR_STOP=1 -c 'BEGIN; CREATE TEMP TABLE probe (id int primary key); INSERT INTO probe VALUES (1); SELECT version(),id FROM probe; ROLLBACK;'
