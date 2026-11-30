#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INIT_SCRIPT="${SCRIPT_DIR}/init_ansible.sh"

grep -Fq 'pip-26.1.1-py3-none-any.whl' "${INIT_SCRIPT}"
if grep -Fq 'pip-26.1-py3-none-any.whl' "${INIT_SCRIPT}"; then
  echo "FAIL: 旧 pip wheel 文件名仍受必需资产检查引用" >&2
  exit 1
fi

/bin/bash -n "${INIT_SCRIPT}"
echo "PIP_ASSET_VERSION=PASS"
