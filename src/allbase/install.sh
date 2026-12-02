#!/bin/bash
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
mv -v "./ant-${archLTGC}" "/bin"
rm -v "./ant-"*
mv -v "./bun-${archLTGC}" "/bin"
rm -v "./bun-"*
mv -v "./deno-${archLTGC}" "/bin"
rm -v "./deno-"*
mv -v "./ende-${archLTGC}" "/bin"
rm -v "./ende-"*
mkdir -p /opt
mv "./nodebase-${archLTGC}" /opt/node
ls -l /opt/node
rm -r "./nodebase-"*
ls -1 "/opt/node/bin" | while IFS= read -r file; do
	ln -s "/opt/node/bin/${file}" "${PREFIX}/bin/${file}"
done
exit
