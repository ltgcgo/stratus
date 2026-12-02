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
mkdir -p /opt
mv "./node-${archLTGC}" /opt/node
rm -rv "./node-"*
ls -1 "/opt/node/bin" | while IFS= read -r file; do
	ln -s "/opt/node/bin/${file}" "${PREFIX}/bin/${file}"
done
exit
