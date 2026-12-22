#!/bin/bash
apt update
apt -o Dpkg::Options::=--force-confnew install --no-install-recommends -y \
	init apt-transport-https ca-certificates \
	coreutils findutils grep procps sed \
	bash brotli curl unzip
apt clean
printf "stratus" > /etc/hostname
chmod 444 /etc/hostname
rm -rvf /etc/apt/sources.list.d
curl -Lo /etc/apt/sources.list "https://github.com/ltgcgo/gel/raw/refs/heads/main/src/slimdeb/etc/apt/sources.list"
sed -i "s/stable/trixie/g" /etc/apt/sources.list
sed -i "s/http:/https:/g" /etc/apt/sources.list
apt update
chsh -s $(realpath $(which bash))
rm /bin/sh
ln -s ./bash /bin/sh
exit
