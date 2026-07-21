#!/bin/bash
set -eu
# cron doesn't inherit container env vars, so dump the PBS_* ones
# to a file that cron jobs can source.
env | grep -E '^PBS_' | sort > /etc/pbs-env
exec /usr/sbin/cron -f
