#!/bin/bash
set -euo pipefail

# Usage: ./android_world/pool_manager/run_manager.sh [--python /path/to/python]

PY=${1:-python3}

export ANDROID_WORLD_IMAGE=${ANDROID_WORLD_IMAGE:-android-world}
export POOL_TARGET=${POOL_TARGET:-24}
export POOL_MIN_IDLE=${POOL_MIN_IDLE:-4}
export POOL_MAX=${POOL_MAX:-32}
export CONTAINER_CPUS=${CONTAINER_CPUS:-2}
export CONTAINER_MEM=${CONTAINER_MEM:-4g}
export ENABLE_KVM=${ENABLE_KVM:-true}
export USE_PRIVILEGED=${USE_PRIVILEGED:-false}
export HOST_INTERFACE=${HOST_INTERFACE:-127.0.0.1}
export DOCKER_NETWORK=${DOCKER_NETWORK:-android-world-net}
export SDK_VOLUME=${SDK_VOLUME:-android-sdk}
export MANAGER_HOST=${MANAGER_HOST:-0.0.0.0}
export MANAGER_PORT=${MANAGER_PORT:-8081}
export PORT_RANGE_START=${PORT_RANGE_START:-5200}
export PORT_RANGE_END=${PORT_RANGE_END:-5299}

# Install manager deps into current environment
if ! ${PY} -c "import fastapi, uvicorn, httpx, docker" >/dev/null 2>&1; then
  echo "Installing android_world pool manager dependencies..."
  ${PY} -m pip install -r android_world/pool_manager/requirements.txt
fi

exec ${PY} -m android_world.pool_manager.manager



