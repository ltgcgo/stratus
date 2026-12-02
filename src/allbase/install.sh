#!/bin/bash
archNative=$(uname -m)
archLTGC=$archNative
case $debArch in
	"x86_64" | "amd64")
		transArch="amd64"
		;;
	"arm64" | "armv8l" | "aarch64")
		transArch="arm64"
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
rm -rv "./nodebase-"*
exit
