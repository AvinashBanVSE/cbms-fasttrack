# Foundation development entry

Use only AvinashBanVSE/cbms-fasttrack for source, branches and pull requests. Check both origin URLs and the intended main revision before work. Keep the Cloud Git restriction in place.

## What carries forward

- [Approved index](https://github.com/AvinashBanVSE/cbms/blob/383ea46f0686cc061fe94d5527caf75783dbdfe6/Documentation/README.md), [Master decisions](https://github.com/AvinashBanVSE/cbms/blob/383ea46f0686cc061fe94d5527caf75783dbdfe6/Documentation/Normative/Master/CBM_MASTER_BUSINESS_AND_ARCHITECTURE_DECISIONS..md) and [Roadmap](https://github.com/AvinashBanVSE/cbms/blob/383ea46f0686cc061fe94d5527caf75783dbdfe6/Documentation/Development/Architecture/CBMS-Greenfield-Development-Roadmap.md) are pinned read-only design references for management. Supply applicable clauses in each FastTrack task. Do not add a second remote.
- Keep the locked backend dependencies, setup and check scripts and [PR runtime check](https://github.com/AvinashBanVSE/cbms-fasttrack/actions/runs/50899750169) from #4. Preserve the lock unless a reviewed dependency change is needed.
- Historical server readiness does not establish Cloud application coverage. No accepted application implementation is assumed.

## First backend batch — GF-01A

Start with one developer from current main on a dedicated branch. Build the Laravel 13 API-only bootstrap and CLI around the existing lock. Define versioning and JSON error behavior from approved clauses before exposing routes. No management or account endpoints, client scaffold or business modules.

| Evidence | Acceptance |
| --- | --- |
| Environment | Follow the published Start skill. Run tools/setup.sh and tools/check.sh inside the configured Debian container. Check PHP 8.4, PCOV, pdo_pgsql, Composer 2 and isolated PostgreSQL 17. Keep TLS verification enabled. |
| Application | Verify CLI boot and real HTTP behavior including negative cases. Review Composer scripts before enabling them. |
| Database | Exercise migrations on a disposable local cluster with separate migration and runtime roles. Verify denied operations, cleanup and repeatability. Never use production credentials. |
| Quality | Run Pint, static analysis, PHPUnit and cumulative coverage against approved thresholds. Add application checks to PR CI. A green dependency probe alone cannot close this batch. |
| Review | Bind applicable requirements to implementation and test evidence. Record missing checks, exact tested commit and results. Management reviews and merges. |

Proceed in Backend dependency order through GF-10 and 11A–11C. Qualify the licensed client template at Client entry after independent Backend acceptance. Track implementation evidence separately from design approval.

## Cloud verification on 2026-12-22 — blocked

Fresh session at bff42dd0e28db87f4d98de2210d91680a0f64f38 had no prebuilt image. Local Docker build succeeded. Composer could not authenticate to github.com for dragonmantank/cron-expression even with the platform CA supplied to Composer, Git and SSL. No HTTP status was reported. Do not treat partial vendor output as ready. Keep repository restrictions and TLS enabled. Resolve approved package access and repeat setup and check in a fresh session before accepting the runtime.

## Quality increment Cloud/CI boundary

Cloud has an established locked-dist denial: the doctrine/inflector dist request returned HTTP 403 from `api.github.com` without credentials. Cloud must not retry that download or use a workaround. Locked dependency installation, syntax lint, Pint, PHPStan, PHPUnit, and PCOV coverage are therefore executed by the read-only-permission GitHub Actions workflow when approved package access is available there.
