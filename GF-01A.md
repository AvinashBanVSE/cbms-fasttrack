# GF-01A evidence

This increment establishes the Laravel 13 API-only application boundary. It has no management, account, or business routes, no frontend, and no inferred business rules. Unknown API paths render JSON `404` responses.

## Evidence

- Verified branch: `feature/gf01a-api-bootstrap`.
- Verified base: `52c1ddbd1b60822c0f1435a7366afacbc027f5d6`.
- PR #6 runtime workflow passed on `7bc37683f8b72b376a91556775e59a3a98f1c361`: [run 50995878046](https://github.com/AvinashBanVSE/cbms-fasttrack/actions/runs/50995878046). Its report records locked Composer installation, the isolated PostgreSQL probe, CLI boot, and 3 tests / 8 assertions under PHP 8.4.29 and Laravel 13.46.0.
- PR #7 quality/runtime workflow passed on `e513203c03d308044f4ec4a28dc6d3d0d37672d5`: [run 51051227780](https://github.com/AvinashBanVSE/cbms-fasttrack/actions/runs/51051227780). Its report records locked dependency setup, Pint, PHPStan, PHPUnit and PCOV coverage; 4 tests / 14 assertions and 60/60 statements in the current bootstrap source. Both PRs are merged into `main` at `8180bb12ce6e599be00e38d6b7f17f759b5ae832`.
- A separate Codex Cloud cold-start attempt remains blocked: Composer received HTTP 403 / unauthenticated access for locked packages from GitHub. No credential workaround or restriction bypass was used. This Cloud-specific failure does not invalidate the successful GitHub Actions runs above.
- The quality workflow runs PHP syntax lint, locked Pint and PHPStan, PHPUnit, and PCOV coverage over non-test application source (`backend/app`, `bootstrap`, `config`, and `routes`); it emits `backend/storage/framework/coverage/clover.xml` without adding an unapproved threshold.

## Remaining scope

GF-01A is not complete acceptance of the full roadmap package. The merged evidence covers the current Laravel bootstrap and its CI checks only. The approved roadmap's G0 readiness gate and explicit Stage 01 authorization must be reconciled before treating later application work as authorized. The current increment does not implement a frontend, database migrations/roles, authorization, tenant isolation, audit invariants, or business modules. Any missing source-dependent obligations remain open and must be traced to approved requirements before implementation. Codex Cloud still cannot independently run Composer while the established package-access denial persists.
