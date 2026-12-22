# CBMS Foundation

This repository is for the configurable foundation of CBMS.

Business modules will be developed separately after the foundation is complete.

## Development environment

Use PHP 8.4 with pdo_pgsql and PCOV, Composer 2 and PostgreSQL 17.
Run `bash tools/setup.sh` from the repository root. Run `bash tools/check.sh` to recheck the toolchain.
These checks cover dependencies and a disposable local PostgreSQL instance. The GF-01A application source and tests are checked by the PR workflow after locked dependencies install.

The dependency manifests come from [the CBMS backend](https://github.com/AvinashBanVSE/cbms/tree/f8fbd26161bc0d3bddc23da6fdd57538e23d9f7f/backend).
Composer application scripts are intentionally skipped until the application is present.
