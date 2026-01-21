source setup_gha_tools.sh

rapids-logger "Downloading limited API wheels"

LIBRMM_WHEELHOUSE=$(
  RAPIDS_PY_WHEEL_NAME="librmm_${RAPIDS_PY_CUDA_SUFFIX}" rapids-get-pr-artifact rmm 2184 cpp wheel
)
RMM_WHEELHOUSE=$(rapids-get-pr-artifact rmm 2184 python wheel --stable)
LIBRAFT_WHEELHOUSE=$(
  RAPIDS_PY_WHEEL_NAME="libraft_${RAPIDS_PY_CUDA_SUFFIX}" rapids-get-pr-artifact raft 2915 cpp wheel
)
PYLIBRAFT_WHEELHOUSE=$(
  rapids-get-pr-artifact raft 2915 python wheel --stable --pkg_name pylibraft
)
LIBCUVS_WHEELHOUSE=$(
  RAPIDS_PY_WHEEL_NAME="libcuvs_${RAPIDS_PY_CUDA_SUFFIX}" rapids-get-pr-artifact cuvs 1687 cpp wheel
)
CUVS_WHEELHOUSE=$(rapids-get-pr-artifact cuvs 1687 python wheel --stable)

cat > "${PIP_CONSTRAINT}" <<EOF
librmm-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${LIBRMM_WHEELHOUSE}"/librmm_*.whl)
rmm-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${RMM_WHEELHOUSE}"/rmm_*.whl)
libraft-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${LIBRAFT_WHEELHOUSE}"/libraft_*.whl)
pylibraft-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${PYLIBRAFT_WHEELHOUSE}"/pylibraft_*.whl)
libcuvs-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${LIBCUVS_WHEELHOUSE}"/libcuvs_*.whl)
cuvs-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${CUVS_WHEELHOUSE}"/cuvs_*.whl)
EOF

pip install cuvs-cu13 --extra-index-url https://pypi.anaconda.org/rapidsai-wheels-nightly/simple/

rapids-logger "limited API wheels installed installed into current environment"
