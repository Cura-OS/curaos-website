#!/usr/bin/env bash
# build-pages.sh: the build that is published. pages.yml publishes its output and ci.yml runs it on every pull request, so
# a pull request fails where the publishing would.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
bash scripts/build.sh --content-dir content --docs-url https://curaos-docs.abualruz.com
bash scripts/offline-smoke.sh
