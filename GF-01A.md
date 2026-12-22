# GF-01A evidence

This increment establishes the Laravel 13 API-only application boundary. It has no management, account, or business routes, no frontend, and no inferred business rules. Unknown API paths render JSON `404` responses.

## Evidence

- Verified branch: `feature/gf01a-api-bootstrap`.
- Verified base: `52c1ddbd1b60822c0f1435a7366afacbc027f5d6`.
- Cloud cold-start image build succeeded with PHP 8.4, Composer 2.8, PCOV, pdo_pgsql, and PostgreSQL 17 packages.
- Cloud Composer install was blocked at the first locked dist package (`doctrine/inflector`, host `github.com`) with `Could not authenticate against github.com`; its source fallback then failed certificate trust. No credentials or bypass were used, and the dependency operation was stopped.
- Application source, syntax, CLI, HTTP, and PHPUnit evidence therefore require normal PR GitHub Actions after locked dependencies install there.
- The quality workflow now runs PHP syntax lint, locked Pint and PHPStan, PHPUnit, and PCOV coverage over non-test application source (`backend/app`, `bootstrap`, `config`, and `routes`); it emits `backend/storage/framework/coverage/clover.xml` without adding an unapproved threshold.

## Remaining scope

GF-01A still needs CI evidence for locked installation, CLI boot, HTTP tests, coverage/static checks, and the isolated PostgreSQL probe. Database roles/migrations, authorization, tenant isolation, audit invariants, and all business modules remain out of scope for this increment. Cloud cannot independently produce this evidence while the established 403 remains in place.
