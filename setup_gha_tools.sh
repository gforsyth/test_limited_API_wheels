export RAPIDS_CUDA_VERSION='13.1'

echo "Pulling down gha-tools into temporary directory for artifact download"

TEMP_BIN=$(mktemp -d)
curl --silent --show-error -L https://github.com/rapidsai/gha-tools/releases/latest/download/tools.tar.gz | tar -xz -C "${TEMP_BIN}"
export PATH="${TEMP_BIN}:${PATH}"

source rapids-init-pip

RAPIDS_PY_CUDA_SUFFIX=$(rapids-wheel-ctk-name-gen "${RAPIDS_CUDA_VERSION}")
export RAPIDS_PY_CUDA_SUFFIX
