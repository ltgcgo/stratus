#!/bin/bash
#apt update
apt -o Dpkg::Options::=--force-confnew install --no-install-recommends -y \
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
mv -v "./porf-${archLTGC}" "/bin/porf"
rm -v "./porf-"*
exit
