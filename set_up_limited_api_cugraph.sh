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
LIBCUGRAPH_WHEELHOUSE=$(
  RAPIDS_PY_WHEEL_NAME="libcugraph_${RAPIDS_PY_CUDA_SUFFIX}" rapids-get-pr-artifact cugraph 5388 cpp wheel
)
PYLIBCUGRAPH_WHEELHOUSE=$(
  rapids-get-pr-artifact cugraph 5388 python wheel --stable --pkg_name pylibcugraph
)
CUGRAPH_WHEELHOUSE=$(
  rapids-get-pr-artifact cugraph 5388 python wheel --stable
)

cat > "${PIP_CONSTRAINT}" <<EOF
librmm-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${LIBRMM_WHEELHOUSE}"/librmm_*.whl)
rmm-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${RMM_WHEELHOUSE}"/rmm_*.whl)
libkvikio-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${LIBKVIKIO_WHEELHOUSE}"/libkvikio_*.whl)
kvikio-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${KVIKIO_WHEELHOUSE}"/kvikio_*.whl)
libcudf-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${LIBCUDF_WHEELHOUSE}"/libcudf_*.whl)
pylibcudf-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${PYLIBCUDF_WHEELHOUSE}"/pylibcudf_*.whl)
cudf-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${CUDF_WHEELHOUSE}"/cudf_*.whl)
libcugraph-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${LIBCUGRAPH_WHEELHOUSE}"/libcugraph_*.whl)
pylibcugraph-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${PYLIBCUGRAPH_WHEELHOUSE}"/pylibcugraph_*.whl)
cugraph-${RAPIDS_PY_CUDA_SUFFIX} @ file://$(echo "${CUGRAPH_WHEELHOUSE}"/cugraph_*.whl)
EOF

pip install cugraph-cu13 --extra-index-url https://pypi.anaconda.org/rapidsai-wheels-nightly/simple/

rapids-logger "limited API wheels installed installed into current environment"
