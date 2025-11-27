#!/bin/bash
set -e

# 启动 rpcbind
echo "Starting rpcbind..."
/sbin/rpcbind -w

# 等待 rpcbind 启动完成
sleep 2

# 检查 rpcbind 是否启动成功
if ! rpcinfo > /dev/null 2>&1; then
    echo "Error: rpcbind failed to start"
    exit 1
fi

echo "rpcbind started successfully"

# 启动 NFS-Ganesha
echo "Starting NFS-Ganesha..."
exec /usr/bin/ganesha.nfsd -F -L STDOUT "$@"
