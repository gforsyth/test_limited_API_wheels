# Testing RAPIDS wheels built with the limited API

All of these wheels have been built in PRs to the various RAPIDS projects.
Each of the per-project setup scripts will handle installing the experimental
wheels for the project itself, as well as the experimental builds of any RAPIDS
projects that are dependencies.

## Example setup using `conda` for base environment

Create the environment, only specifying the CUDA version and making sure that
`pip` is installed so we can install the experimental wheels.

```
mamba create -n cuvs_test_sabi python=3.13 cuda-version=13.1 pip
```

Activate the environment

``` sh
conda activate cuvs_test_sabi
```

Once the environment is activated, `source` the appropriate setup file for your
project:

``` sh
source set_up_limited_api_cuvs.sh
```

Check that the installed wheel contains files ending in `abi3.so`, indicating
that the wheel was built with limited API support:

``` sh
$ pip show -f cuvs-cu13 | grep abi3.so
cuvs/cluster/kmeans/kmeans.abi3.so
cuvs/common/cydlpack.abi3.so
cuvs/common/device_tensor_view.abi3.so
cuvs/common/exceptions.abi3.so
cuvs/common/mg_resources.abi3.so
cuvs/common/resources.abi3.so
cuvs/distance/distance.abi3.so
cuvs/neighbors/all_neighbors/all_neighbors.abi3.so
cuvs/neighbors/brute_force/brute_force.abi3.so
cuvs/neighbors/cagra/cagra.abi3.so
cuvs/neighbors/filters/filters.abi3.so
cuvs/neighbors/hnsw/hnsw.abi3.so
cuvs/neighbors/ivf_flat/ivf_flat.abi3.so
cuvs/neighbors/ivf_pq/ivf_pq.abi3.so
cuvs/neighbors/mg/cagra/cagra.abi3.so
cuvs/neighbors/mg/ivf_flat/ivf_flat.abi3.so
cuvs/neighbors/mg/ivf_pq/ivf_pq.abi3.so
cuvs/neighbors/nn_descent/nn_descent.abi3.so
cuvs/neighbors/refine.abi3.so
cuvs/neighbors/tiered_index/tiered_index.abi3.so
cuvs/neighbors/vamana/vamana.abi3.so
cuvs/preprocessing/quantize/binary/binary.abi3.so
cuvs/preprocessing/quantize/scalar/scalar.abi3.so
```


## Example setup using `uv/venv` for base environment

Create a new venv and activate it using `uv`.

``` sh
uv venv -n cudf_venv --python 3.13  # make sure Python is >=3.10,<=3.13
```

``` sh
source cudf_venv/bin/activate
```

This is a bit awkward, but now use `uv` to install `pip` in the venv:

``` sh
uv pip install pip
```

Confirm that `which pip` shows you in the clean venv:

``` sh
$ which pip
/home/gforsyth/github.com/rapidsai/test_sabi_wheels/cudf_venv/bin/pip
```

Now `source` the appropriate setup file for your project:

``` sh
source set_up_limited_api_cudf.sh
```
