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
mv -v "./ant-${archLTGC}" "/bin/ant"
rm -v "./ant-"*
mv -v "./bun-${archLTGC}" "/bin/bun"
rm -v "./bun-"*
mv -v "./deno-${archLTGC}" "/bin/deno"
rm -v "./deno-"*
mv -v "./ende-${archLTGC}" "/bin/ende"
rm -v "./ende-"*
mv -v "./porf-${archLTGC}" "/bin/porf"
rm -v "./porf-"*
mv -v "./tjs-${archLTGC}" "/bin/tjs"
rm -v "./tjs-"*
mkdir -p /opt
mv "./nodebase-${archLTGC}" /opt/node
ls -l /opt/node
rm -r "./nodebase-"*
ls -1 "/opt/node/bin" | while IFS= read -r file; do
	ln -s "/opt/node/bin/${file}" "${PREFIX}/bin/${file}"
done
exit
