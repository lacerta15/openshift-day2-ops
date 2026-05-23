#!/bin/bash
# etcd backup for OpenShift 4.x
# Run on a control plane node
BACKUP_DIR="/home/core/etcd-backup-$(date +%Y%m%d)"
mkdir -p "$BACKUP_DIR"

/usr/local/bin/cluster-backup.sh "$BACKUP_DIR"

# Copy to storage
scp -r "$BACKUP_DIR" backup-server:/backup/openshift/
echo "etcd backup complete: $BACKUP_DIR"
