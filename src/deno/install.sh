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
mv -v "./deno-${archLTGC}" "/bin"
rm -v "./deno-"*
exit
