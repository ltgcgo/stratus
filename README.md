# stratus
☕️ JavaScript runtime containers.

The base image is Debian on `amd64` and `arm64`. Intended for both CI/CD and general development use.

To quickly test the runtimes out, run the following command:

```sh
podman run --rm -it -v "$PWD:/data:O" docker.io/ltgc/stratus:allbase bash
```

## Variants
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

The Porffor container includes Zig for easy cross-platform compiling, however cross-platform compiling isn't yet fully supported. `all` and `allbase` do not support cross-platform compiling for Porffor.