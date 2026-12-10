#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR=$(cd "$(dirname "$0")" && pwd)

grep -Fq 'super_read_only      = {{' "$SCRIPT_DIR/playbooks/site/mysql/02_configure.yml"
grep -Fq "inventory_hostname == mysql_primary_ip else 'ON'" "$SCRIPT_DIR/playbooks/site/mysql/02_configure.yml"
grep -Fq "SET GLOBAL read_only=ON; SET GLOBAL super_read_only=ON; SET PERSIST super_read_only=ON;" "$SCRIPT_DIR/playbooks/site/mysql/03_replication.yml"
grep -Fq "rejectattr('role', 'equalto', 'primary')" "$SCRIPT_DIR/playbooks/site/mysql/03_replication.yml"
grep -Fq "DROP USER IF EXISTS '{{ mysql_repl_user }}'@'%';" "$SCRIPT_DIR/playbooks/site/mysql/03_replication.yml"
grep -Fq 'cmd: systemctl is-active {{ mysql_service_name }}' "$SCRIPT_DIR/playbooks/site/mysql/06_failover_boundary.yml"
grep -Fq "mysql_restart_regression_authorized: false" "$SCRIPT_DIR/playbooks/group_vars/mysql.yml"
grep -Fq 'systemctl is-active mysql keepalived' "$SCRIPT_DIR/playbooks/site/mysql/操作说明.md"
! grep -Fq 'systemctl is-active mysqld keepalived' "$SCRIPT_DIR/playbooks/site/mysql/操作说明.md"

printf 'PASS: MySQL 服务名、Replica 只读保护、精确复制来源迁移与回归授权门槛已静态核验\n'
