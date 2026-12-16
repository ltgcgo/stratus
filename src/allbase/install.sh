#!/bin/bash
#apt update
apt -o Dpkg::Options::=--force-confnew install --no-install-recommends -y \
	libatomic1 \
	binutils pkgconf libbrotli-dev libssl-dev libuv1-dev zlib1g-dev libzstd-dev
apt clean

archNative=$(uname -m)
archLTGC=$archNative
case $archNative in
	"x86_64" | "amd64")
		archLTGC="amd64"
		;;
	"arm64" | "armv8l" | "aarch64")
		archLTGC="arm64"
		;;
esac
mv -v "./ant" "/bin/ant"
mv -v "./bun" "/bin/bun"
mv -v "./deno" "/bin/deno"
mv -v "./ende" "/bin/ende"
mv -v "./porf" "/bin/porf"
mv -v "./tjs" "/bin/tjs"
mkdir -p /opt
mv "./nodebase" /opt/node
ls -l /opt/node
ls -1 "/opt/node/bin" | while IFS= read -r file; do
	ln -s "/opt/node/bin/${file}" "${PREFIX}/bin/${file}"
done
exit
