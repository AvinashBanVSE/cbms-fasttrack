# CBMS Foundation

Work only in AvinashBanVSE/cbms-fasttrack. Start each task from current main on a dedicated branch. Submit one focused PR per coherent batch. Management reviews and merges.
Keep business modules out of scope. Preserve tenant isolation, authorization, audit invariants and separate database roles. Never use production data, credentials or remote databases.
Use bash tools/setup.sh and bash tools/check.sh. Run focused checks while editing. Before integration run the full applicable suite, including PostgreSQL tests for database changes. Report missing checks and failures explicitly. Do not weaken existing tests or thresholds.
Do not infer business rules from chat history. Use approved requirements and report ambiguous dependencies before changing shared contracts.

## Codex Cloud startup

Read [Foundation entry](FOUNDATION.md). From /workspace/cbms-fasttrack verify the origin fetch and push URLs both point to AvinashBanVSE/cbms-fasttrack, the requested revision and initial status. Stop on a mismatch. In Cloud, run the PHP scripts inside Docker. The host may not have PHP and the image may be absent even after publication. Report a missing image and use the following equivalent of the approved install and start steps before editing. Keep the existing network policy and approval controls. Stop and report any failure.

```bash
set -euo pipefail
cd /workspace/cbms-fasttrack
test -f "${CODEX_PROXY_CERT:?Platform CA unavailable}"
if ! docker image inspect cbms-fasttrack-trixie >/dev/null 2>&1; then
  docker build -t cbms-fasttrack-trixie - <<'DOCKERFILE'
FROM debian:trixie-slim
RUN apt-get update && apt-get install -y --no-install-recommends php8.4-cli php8.4-common php8.4-curl php8.4-intl php8.4-mbstring php8.4-pcov php8.4-pgsql php8.4-xml php8.4-zip composer postgresql-17 ca-certificates git unzip
WORKDIR /workspace
DOCKERFILE
fi
docker run --rm -v "$CODEX_PROXY_CERT:/tmp/platform-ca.pem:ro" \
  -e COMPOSER_CAFILE=/tmp/platform-ca.pem \
  -v /workspace/cbms-fasttrack:/workspace -w /workspace \
  cbms-fasttrack-trixie bash -ec 'bash tools/setup.sh && bash tools/check.sh'
```
