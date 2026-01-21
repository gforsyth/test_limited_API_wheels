source setup_gha_tools.sh

rapids-logger "Downloading limited API wheels"

LIBRMM_WHEELHOUSE=$(
  RAPIDS_PY_WHEEL_NAME="librmm_${RAPIDS_PY_CUDA_SUFFIX}" rapids-get-pr-artifact rmm 2184 cpp wheel
)
RMM_WHEELHOUSE=$(
  rapids-get-pr-artifact rmm 2184 python wheel --stable
)
LIBKVIKIO_WHEELHOUSE=$(
  RAPIDS_PY_WHEEL_NAME="libkvikio_${RAPIDS_PY_CUDA_SUFFIX}" rapids-get-pr-artifact kvikio 892 cpp wheel
)
KVIKIO_WHEELHOUSE=$(
  rapids-get-pr-artifact kvikio 892 python wheel --stable
)
LIBCUDF_WHEELHOUSE=$(
  RAPIDS_PY_WHEEL_NAME="libcudf_${RAPIDS_PY_CUDA_SUFFIX}" rapids-get-pr-artifact cudf 20974 cpp wheel
)
PYLIBCUDF_WHEELHOUSE=$(
  rapids-get-pr-artifact cudf 20974 python wheel --stable --pkg_name pylibcudf
)
CUDF_WHEELHOUSE=$(
  rapids-get-pr-artifact cudf 20974 python wheel --stable
)
LIBCUML_WHEELHOUSE=$(
  RAPIDS_PY_WHEEL_NAME="libcuml_${RAPIDS_PY_CUDA_SUFFIX}" rapids-get-pr-artifact cuml 7659 cpp wheel
)
CUML_WHEELHOUSE=$(rapids-get-pr-artifact cuml 7659 python wheel --stable)

cat > "${PIP_CONSTRAINT}" <<EOF
librmm-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${LIBRMM_WHEELHOUSE}"/librmm_*.whl)
rmm-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${RMM_WHEELHOUSE}"/rmm_*.whl)
libkvikio-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${LIBKVIKIO_WHEELHOUSE}"/libkvikio_*.whl)
kvikio-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${KVIKIO_WHEELHOUSE}"/kvikio_*.whl)
libcudf-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${LIBCUDF_WHEELHOUSE}"/libcudf_*.whl)
pylibcudf-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${PYLIBCUDF_WHEELHOUSE}"/pylibcudf_*.whl)
cudf-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${CUDF_WHEELHOUSE}"/cudf_*.whl)
libcuml-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${LIBCUML_WHEELHOUSE}"/libcuml_*.whl)
cuml-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${CUML_WHEELHOUSE}"/cuml_*.whl)
EOF

pip install cuml-cu13 --extra-index-url https://pypi.anaconda.org/rapidsai-wheels-nightly/simple/

rapids-logger "limited API wheels installed installed into current environment"
