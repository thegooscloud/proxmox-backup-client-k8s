#!/bin/bash
set -eu

# cron doesn't inherit container env vars, so dump the PBS_* ones
# to a file that cron jobs can source.
mapfile -t pbs_vars < <(compgen -e | grep '^PBS_')
if ((${#pbs_vars[@]})); then
  declare -p "${pbs_vars[@]}" | sed 's/^declare -x //' > /etc/pbs-env
fi

exec /usr/sbin/cron -f
