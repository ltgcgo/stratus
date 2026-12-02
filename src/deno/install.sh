#!/bin/bash
apt update
apt install -y init libatomic1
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
mv -v "./deno-${archLTGC}" "/bin/deno"
rm -v "./deno-"*
exit
