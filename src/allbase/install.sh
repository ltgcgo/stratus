#!/bin/bash
apt update
apt -o Dpkg::Options::=--force-confnew install --no-install-recommends -y \
	init bash coreutils findutils grep procps sed libatomic1
apt clean
chsh -s $(realpath $(which bash))
rm /bin/sh
ln -s ./bash /bin/sh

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
