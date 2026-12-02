#!/bin/bash
apt update
apt -o Dpkg::Options::=--force-confnew install --no-install-recommends -y \
	init bash brotli ca-certificates coreutils curl findutils grep procps sed
apt clean
chsh -s $(realpath $(which bash))
rm /bin/sh
ln -s ./bash /bin/sh
exit
