#!/bin/bash
#apt update
apt -o Dpkg::Options::=--force-confnew install --no-install-recommends -y \
	binutils make pkgconf libbrotli-dev libc6-dev zlib1g-dev libzstd-dev
#	clang lld llvm
apt clean

mkdir -p /opt/

# Configure Go
mv ./go /opt/
ln -s /opt/go/bin/go /bin/
ln -s /opt/go/bin/gofmt /bin/

# Configure Zig and C/C++
mv ./zig /opt/
ln -s /opt/zig/zig /bin/

# Configure C and C++ alias
mkdir -p /opt/zigcx
mv ar /opt/zigcx/
mv c++ /opt/zigcx/
mv cc /opt/zigcx/
mv objcopy /opt/zigcx/
mv objdump /opt/zigcx/
mv ranlib /opt/zigcx/
ls -1 /opt/zigcx/ | while IFS= read -r file; do
	ln -s "/opt/zigcx/${file}" "/bin/" 2>/dev/null && echo "Linked ${file} to Zig."
done
ln -s ./cc /bin/clang
ln -s ./cc /bin/gcc
ln -s ./c++ /bin/clang++
ln -s ./c++ /bin/g++

# Configure Rust
export CARGO_HOME=/opt/cargo
export RUSTUP_HOME=/opt/rustup
curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y --no-modify-path --default-toolchain stable --profile minimal
ls -1 /opt/cargo/bin/ | while IFS= read -r file; do
	ln -s "/opt/cargo/bin/${file}" "/bin/"
done
rustup component add clippy
rustup component add llvm-tools
#rustup component add rustfmt
#rustup component add rust-analyzer
#rustup component add rust-src
rustup target add x86_64-unknown-linux-gnu
rustup target add x86_64-unknown-linux-musl
#rustup target add x86_64-linux-android
rustup target add aarch64-unknown-linux-gnu
rustup target add aarch64-unknown-linux-musl
rustup target add aarch64-linux-android
rustup target add riscv64gc-unknown-linux-gnu
#rustup target add wasm32-unknown-unknown
#rustup target add wasm32-wasip2
#rustup target add x86_64-unknown-freebsd
#rustup target add x86_64-apple-darwin
rustup target add x86_64-pc-windows-gnu
#rustup target add x86_64-unknown-netbsd
#rustup target add aarch64-apple-darwin
exit
