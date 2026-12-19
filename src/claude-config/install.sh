#!/bin/sh
set -e

# Pre-create the mount point owned by the container user. When the volume is
# still empty, Docker copies this ownership onto it on first mount.
mkdir -p /opt/claude-config
chown "${_REMOTE_USER:-root}:" /opt/claude-config
