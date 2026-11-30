#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PLAYBOOK="${SCRIPT_DIR}/playbooks/site/mongodb/03_auth.yml"

grep -Fq 'MONGODB_URI:' "${PLAYBOOK}"
grep -Fq 'mongosh "$MONGODB_URI"' "${PLAYBOOK}"
grep -Fq 'no_log: true' "${PLAYBOOK}"
grep -Fq 'MONGODB_PASSWORD_B64' "${PLAYBOOK}"
grep -Fq 'Buffer.from(process.env.MONGODB_PASSWORD_B64' "${PLAYBOOK}"
grep -Fq 'db.updateUser' "${PLAYBOOK}"
if grep -Fq ' -p$' "${PLAYBOOK}" || grep -Fq 'stdin: "{{ mongodb_admin_password }}' "${PLAYBOOK}" || grep -Fq 'pwd: .*mongodb_admin_password' "${PLAYBOOK}" || grep -Fq ' -p {{ mongodb_admin_password }}' "${PLAYBOOK}"; then
  echo "FAIL: MongoDB 认证密码不得使用不安全的提示或回显参数路径" >&2
  exit 1
fi
echo "MONGODB_AUTH_PASSWORD_CHANNEL=PASS"
