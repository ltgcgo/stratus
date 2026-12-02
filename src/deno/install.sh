#!/bin/bash
apt update
apt -o Dpkg::Options::=--force-confnew install --no-install-recommends -y \
	init bash coreutils findutils grep procps sed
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
mv -v "./deno-${archLTGC}" "/bin/deno"
rm -v "./deno-"*
exit
