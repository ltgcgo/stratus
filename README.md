# stratus
☕️ JavaScript runtime containers.

The base image is Debian on `amd64` and `arm64`. Intended for both CI/CD and general development use.

## Variants
| Runtimes | `amd64` | `arm64` | `riscv64` |
| -------- | ------- | ------- | --------- |
| Ant | Yes | Yes | No |
| Bun | Yes | Yes | No |
| Deno | Yes | Yes | No |
| Ende | Yes | Yes | No |
| Node.js | Yes | Yes | No |
| Txiki.js | Yes | Yes | Yes |

- `all`: All latest runtimes supported by _Fly Leaf_ ([Codeberg](https://codeberg.org/ltgc/stratus), [GitHub](https://github.com/ltgcgo/fly-leaf)).
- `allbase`: All latest baseline runtimes supported by _Fly Leaf_.
- `ant`: [Ant](https://antjs.org/) latest.
- `bun`: [Bun](https://bun.sh/) latest.
- `deno`: [Deno](https://deno.land/) latest.
- `ende`: [Ende](https://ende.sh/) latest.
- `nodebase`: [Node.js](https://nodejs.org/) LTS baseline, the oldest supported Node.js LTS version.
- `node`: [Node.js](https://nodejs.org/) LTS latest.
- `txiki`: [Txiki.js](https://txikijs.org/) latest. Binaries fetched from [our own build service](https://github.com/ltgcgo/build-service-bin/releases/tag/build-txiki).

Porffor isn't yet included due to an unknown dependency graph. Zig will be included for easy cross-platform compiling.