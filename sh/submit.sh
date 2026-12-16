#!/bin/bash
targetName=stratus
imageName="${targetName}-${1}"

function try_submit {
	local archLTGC="${1}"
	local qemuCPUm="${2}"

	QEMU_CPU="${qemuCPUm}" podman build --squash-all --platform "linux/${archLTGC}" --manifest "${imageName}" .
	#QEMU_CPU="${qemuCPUm}" podman build --platform "linux/${archLTGC}" --manifest "${imageName}" .
	if [ "$?" != "0" ]; then
		echo "Image build failed. Attempting to skip the step..."
	fi
}

if [ -d "./dist/${1}/" ] ; then
	cd "./dist/${1}"
	podman manifest rm "${imageName}" 2>/dev/null || true
	podman manifest create "${imageName}"
	try_submit "amd64" "Nehalem-v1"
	try_submit "arm64" "cortex-a55"
	# try_submit "riscv64" "rva22u64"
	podman manifest push --all "${imageName}" "ghcr.io/ltgcgo/${targetName}:${1}"
	podman manifest push --all "${imageName}" "codeberg.org/ltgc/${targetName}:${1}"
	podman manifest push --all "${imageName}" "docker.io/ltgc/${targetName}:${1}"
	cd ../..
else
	echo "Image \"${1}\" not found."
fi
exit
