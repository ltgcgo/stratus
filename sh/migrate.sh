#!/bin/bash
exit
ls -1 ./src | while IFS= read -r folder; do
	if [ -d "./src/${folder}/includes" ]; then
		if [ -d "./src/${folder}/includes-amd64" ]; then
			cd "./src/${folder}/includes"
			cp -P "./install.sh" "../includes-amd64"
			ls -1 *-amd64 | while IFS= read -r file; do
				mv "${file}" "../includes-amd64/${file/-amd64/}"
			done
			cd ../../..
		fi
		if [ -d "./src/${folder}/includes-arm64" ]; then
			cd "./src/${folder}/includes"
			cp -P "./install.sh" "../includes-arm64"
			ls -1 *-arm64 | while IFS= read -r file; do
				mv "${file}" "../includes-arm64/${file/-arm64}"
			done
			cd ../../..
		fi
		rm "./src/${folder}/includes/install.sh"
		rmdir "./src/${folder}/includes"
	fi
done
exit