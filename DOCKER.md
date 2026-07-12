# VTA/VTC in Docker

Docker files for local development and testing of the VTA/VTC.


## Containerized deployment

To build the VTA and VTC containerized deployment:

```bash
docker build --build-arg APP=vta -t vta .
docker build --build-arg APP=vtc -t vtc .
```

To run a VTA in the container:

```bash
docker run \
  --rm \
  -ti \
  -v "${PWD}/.vscode/data/vta:/data" \
  --network host \
  vta
```
To run a VTC in the container:

```bash
docker run \
  --rm \
  -ti \
  -v "${PWD}/.vscode/data/vtc:/data" \
  --network host \
  vtc
```


## Containerized build environment

To build the container for development:

```bash
docker build -t vt-builder -f ./Dockerfile.builder .
```

To utilize cargo inside the build environment as your current user, while keeping the cargo cache and user home directory in a centralized folder under `.vscode/data`, use:

```bash
alias cargo='docker run --rm -ti -v "/etc/passwd:/etc/passwd:ro" -v "${PWD}/.vscode/data/home:${HOME}" -v "${PWD}:${PWD}" -w "${PWD}" -e CARGO_HOME=${HOME}/cargo --user $(id -u):$(id -g) -e HOME=${HOME} --network host vt-builder cargo'
```

From here out, all use of `cargo` will work just like using a standard Rust dev environment.

