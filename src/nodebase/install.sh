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
mkdir -p /opt
mv "./nodebase-${archLTGC}" /opt/node
ls -l /opt/node
rm -r "./nodebase-"*
ls -1 "/opt/node/bin" | while IFS= read -r file; do
	ln -s "/opt/node/bin/${file}" "${PREFIX}/bin/${file}"
done
exit
