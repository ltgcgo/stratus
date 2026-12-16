# stratus
☕️ Development containers for various languages.

The base image is Debian on `amd64` and `arm64`. Intended for both CI/CD and general development use.

To quickly test the runtimes out without starting `systemd`, run the following command:

```sh
podman run --rm -it -v "$PWD:/data:O" docker.io/ltgc/stratus:allbase bash
```

The images are published to [Codeberg](https://codeberg.org/ltgc/-/packages/container/stratus), [GitHub](https://github.com/ltgcgo/stratus/pkgs/container/stratus) and [Docker Hub](https://hub.docker.com/r/ltgc/stratus).

## Variants
Check the existence of tags before using!

### Runtimes
| Runtimes | `amd64` | `arm64` | `riscv64` |
| -------- | ------- | ------- | --------- |
| Ant | Yes | Yes | No |
| Bun | Yes | Yes | No |
| Deno | Yes | Yes | No |
| Ende | Yes | Yes | No |
| Node.js | Yes | Yes | No |
| Porffor | Yes | Yes | No |
| Txiki.js | Yes | Yes | Yes |

- `all`: All latest runtimes supported by _Fly Leaf_ ([Codeberg](https://codeberg.org/ltgc/stratus), [GitHub](https://github.com/ltgcgo/fly-leaf)).
- `allbase`: All latest baseline runtimes supported by _Fly Leaf_.
- `ant`: [Ant](https://antjs.org/) latest.
- `bun`: [Bun](https://bun.sh/) latest.
- `deno`: [Deno](https://deno.land/) latest.
- `ende`: [Ende](https://ende.sh/) latest.
- `nodebase`: [Node.js](https://nodejs.org/) LTS baseline, the oldest supported Node.js LTS version.
- `node`: [Node.js](https://nodejs.org/) LTS latest.
- `porffor`: [Porffor](https://porffor.dev/) latest.
- `txiki`: [Txiki.js](https://txikijs.org/) latest. Binaries fetched from [our own build service](https://github.com/ltgcgo/build-service-bin/releases/tag/build-txiki).

Several things to notice:
- The Porffor container includes Zig for easy cross-platform compiling, however cross-platform compiling isn't yet fully supported. `all` and `allbase` do not support cross-platform compiling for Porffor.
- Belladonna is included with Fly Leaf whenever available.

### Serverless function development
Stratus does not currently provide such images until Fly Leaf supports any.

### Other
- `native`: Compiler toolchains for native development.
  - Latest stable compilers for Go, Rust and Zig are available. C and C++ support is provided by Zig.
  - A single swappable JS runtime supported by Fly Leaf is also included for various purposes. Stick to async-only Deno APIs to keep your scripts functional, which the list is [available on JSR](https://jsr.io/@ltgc/fly-leaf/doc/async).
  - [`rust-codegen-c`](https://github.com/rustic-compiler/rustc_codegen_c) is also included for broader compiling support whenever available.