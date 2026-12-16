"use strict";

// Run this script on Deno, Ende, Dodo, or on any supported runtime via Fly Leaf. Only used async APIs to keep maximum compatibility.

const downloadTo = async (path, url) => {
	const fileHandle = await Deno.open(path, {
		read: false,
		write: true,
		create: true,
		truncate: true
	});
	try {
		console.info(`Downloading "${path}" from "${url}"...`);
		const response = await fetch(url, {
			signal: AbortSignal.timeout(300000)
		});
		if (!response.ok) throw(new TypeError(`Invalid response status: ${response.status}`));
		await response.body.pipeTo(fileHandle.writable);
		console.info(`Finished downloading "${path}" from "${url}".`);
	} catch (err) {
		console.info(`Downloading "${path}" from "${url}" has errored out.`);
		try {
			fileHandle.close();
		} catch (err) {};
		try {
			await Deno.remove(path);
		} catch (err) {};
		throw(err);
	};
};

const timeNow = Math.floor(Date.now() / 86400000) * 86400000;

try {
	console.info(`Downloading Node.js version manifest...`);
	const manifestVersion = await (await fetch("https://nodejs.org/download/release/index.json")).json();
	let ltsLatest = {
		"date": 0
	};
	for (const entry of manifestVersion) {
		if (typeof entry?.lts !== "string") continue;
		const parsedEpoch = (new Date(entry?.date)).getTime();
		if (parsedEpoch > ltsLatest.date) {
			ltsLatest = {
				"version": entry?.version,
				"date": parsedEpoch
			};
		};
	};
	console.info(`Discovered the latest Node.js LTS release to be: "${ltsLatest.version}".`);
	(await Promise.allSettled([
		downloadTo(`cache/archive/node-amd64.tar.xz`, `https://nodejs.org/dist/${ltsLatest.version}/node-${ltsLatest.version}-linux-x64.tar.xz`),
		downloadTo(`cache/archive/node-arm64.tar.xz`, `https://nodejs.org/dist/${ltsLatest.version}/node-${ltsLatest.version}-linux-arm64.tar.xz`)
	])).forEach((e) => {
		if (e.status === "rejected") {
			console.error(e.reason);
		};
	});
	console.info(`Downloading Node.js release schedule...`);
	const manifestSchedule = await (await fetch ("https://raw.githubusercontent.com/nodejs/Release/main/schedule.json")).json();
	let ltsBasicMajor = {
		"date": Infinity
	}, ltsBasic = {
		"date": 0
	};
	for (const version in manifestSchedule) {
		const entry = manifestSchedule[version];
		if (typeof entry?.lts !== "string") continue;
		const parsedEpoch = (new Date(entry?.end)).getTime();
		if (parsedEpoch >= timeNow + 7776000000) {
			if (parsedEpoch >= ltsBasicMajor.date) continue;
			ltsBasicMajor = {
				version,
				"date": parsedEpoch
			};
		};
	};
	for (const entry of manifestVersion) {
		if (entry?.version?.indexOf(ltsBasicMajor.version) !== 0) continue;
		const parsedEpoch = (new Date(entry?.date)).getTime();
		if (parsedEpoch > ltsBasic.date) {
			ltsBasic = {
				"version": entry?.version,
				"date": parsedEpoch
			};
		};
	};
	console.info(`Discovered the oldest Node.js LTS release to be: "${ltsBasic.version}".`);
	(await Promise.allSettled([
		downloadTo(`cache/archive/nodebase-amd64.tar.xz`, `https://nodejs.org/dist/${ltsBasic.version}/node-${ltsBasic.version}-linux-x64.tar.xz`),
		downloadTo(`cache/archive/nodebase-arm64.tar.xz`, `https://nodejs.org/dist/${ltsBasic.version}/node-${ltsBasic.version}-linux-arm64.tar.xz`)
	])).forEach((e) => {
		if (e.status === "rejected") {
			console.error(e.reason);
		};
	});
} catch (err) {
	console.error(`Node.js download error: ${err.name}: ${err.message}`);
};

(await Promise.allSettled([
	//downloadTo(`cache/archive/ant-arm64.zip`, `https://github.com/theMackabu/ant/releases/latest/download/ant-linux-aarch64.zip`),
	//downloadTo(`cache/archive/ant-amd64.zip`, `https://github.com/theMackabu/ant/releases/latest/download/ant-linux-x64.zip`),
	downloadTo(`cache/archive/ant-arm64`, `https://github.com/theMackabu/ant/releases/latest/download/ant-linux-aarch64`),
	downloadTo(`cache/archive/ant-amd64`, `https://github.com/theMackabu/ant/releases/latest/download/ant-linux-x64`),
	downloadTo(`cache/archive/bun-arm64.zip`, `https://github.com/oven-sh/bun/releases/latest/download/bun-linux-aarch64.zip`),
	downloadTo(`cache/archive/bun-amd64.zip`, `https://github.com/oven-sh/bun/releases/latest/download/bun-linux-x64.zip`),
	downloadTo(`cache/archive/deno-arm64.zip`, `https://github.com/denoland/deno/releases/latest/download/deno-aarch64-unknown-linux-gnu.zip`),
	downloadTo(`cache/archive/deno-amd64.zip`, `https://github.com/denoland/deno/releases/latest/download/deno-x86_64-unknown-linux-gnu.zip`),
	downloadTo(`cache/archive/ende-arm64.zip`, `https://github.com/theende/ende/releases/latest/download/ende-aarch64-unknown-linux-gnu.zip`),
	downloadTo(`cache/archive/ende-amd64.zip`, `https://github.com/theende/ende/releases/latest/download/ende-x86_64-unknown-linux-gnu.zip`),
	downloadTo(`cache/archive/porffor-arm64.tar.gz`, `https://github.com/CanadaHonk/porffor/releases/latest/download/porffor-linux-arm64.tar.gz`),
	downloadTo(`cache/archive/porffor-amd64.tar.gz`, `https://github.com/CanadaHonk/porffor/releases/latest/download/porffor-linux-x64.tar.gz`),
	downloadTo(`cache/archive/txiki-arm64.br`, `https://github.com/ltgcgo/build-service-bin/releases/download/build-txiki/tjs-arm64-linux-gnu.br`),
	downloadTo(`cache/archive/txiki-amd64.br`, `https://github.com/ltgcgo/build-service-bin/releases/download/build-txiki/tjs-amd64-linux-gnu.br`)
])).forEach((e) => {
	if (e.status === "rejected") {
		console.error(e.reason);
	};
});

try {
	console.info(`Downloading Go version manifest...`);
	const manifestVersion = await (await fetch("https://go.dev/dl/?mode=json")).json();
	let latest;
	for (const e of manifestVersion) {
		if (e.stable) {
			latest = e.version;
			break;
		};
	};
	console.info(`Discovered the latest Go release to be: "${latest}".`);
	(await Promise.allSettled([
		downloadTo(`cache/archive/go-amd64.tar.gz`, `https://go.dev/dl/${latest}.linux-amd64.tar.gz`),
		downloadTo(`cache/archive/go-arm64.tar.gz`, `https://go.dev/dl/${latest}.linux-arm64.tar.gz`)
	])).forEach((e) => {
		if (e.status === "rejected") {
			console.error(e.reason);
		};
	});
} catch (err) {
	console.error(`Go download error: ${err.name}: ${err.message}`);
};

try {
	console.info(`Downloading Zig list of mirrors...`);
	const mirrorsRaw = (await (await fetch("https://ziglang.org/download/community-mirrors.txt")).text()).split("\n");
	const mirrorsDedup = new Set();
	for (const e of mirrorsRaw) {
		if (e?.length > 0) {
			mirrorsDedup.add(e);
		};
	};
	const mirrorsAll = [];
	for (const e of mirrorsDedup) {
		mirrorsAll.splice(Math.floor(Math.random() * (mirrorsAll.length + 1)), 0, e);
	};
	mirrorsAll.push("https://ziglang.org/download"); // When all others fail.
	let manifestVersion, selectedMirror;
	for (const mirrorRoot of mirrorsAll) {
		console.info(`Downloading Zig version manifest from mirror "${mirrorRoot}/"...`);
		let response;
		try {
			response = await fetch(`${mirrorRoot}/index.json`, {
				signal: AbortSignal.timeout(3000)
			});
			if (!response.ok) throw(new TypeError(`Response is not valid.`));
			manifestVersion = await response.json();
			selectedMirror = mirrorRoot;
			break;
		} catch (err) {
			console.error(`Mirror "${mirrorRoot}/" is not available (${err.name}: ${err.message}). Switching mirror...`);
			continue;
		};
	};
	if (!(selectedMirror?.length > 0)) {
		throw(`No mirrors are available.`);
	} else if (!manifestVersion) {
		throw(`Version manifest is not available.`);
	};
	let latest;
	for (const e in manifestVersion) {
		if (!/^\w+$/i.test(e)) {
			latest = e;
			break;
		};
	};
	console.info(`Discovered the latest Zig release to be: "${latest}".`);
	console.debug(`Selected download mirror: ${selectedMirror}/`);
	(await Promise.allSettled([
		downloadTo(`cache/archive/zig-amd64.tar.xz`, `${selectedMirror}/${latest}/zig-x86_64-linux-${latest}.tar.xz`),
		downloadTo(`cache/archive/zig-arm64.tar.xz`, `${selectedMirror}/${latest}/zig-aarch64-linux-${latest}.tar.xz`)
	])).forEach((e) => {
		if (e.status === "rejected") {
			console.error(e.reason);
		};
	});
} catch (err) {
	console.error(`Zig version fetch error: ${err.name}: ${err.message}`);
};
