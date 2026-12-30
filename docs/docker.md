# krABMaga core image

The [Dockerfile](../Dockerfile) in the root of this repository builds the krABMaga **core image**:

- Ubuntu 26.04.
- The system libraries needed by `cargo run --release` and `cargo run --release --features visualization`.
- The Rust toolchain, installed with rustup.

The image contains no example and no krABMaga code, the examples download krABMaga from crates.io when they are compiled. The [examples](https://github.com/krABMaga/examples) repository builds the image of each example on top of it, with `FROM krabmaga:0.6`.

## Build the image

From the root of this repository, run:

```sh
docker build --platform linux/amd64 -t krabmaga:0.6 .
```

- `--platform linux/amd64`: the images are built for amd64. On Apple Silicon they run through emulation.
- `-t krabmaga:0.6`: name and tag used by the `FROM` of the examples.

To run the examples, with the native window or in the browser, see `docs/docker.md` in the
[examples](https://github.com/krABMaga/examples) repository.
