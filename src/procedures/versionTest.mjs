"use strict";

// Run this script on Deno, Ende, Dodo, or on any supported runtime via Fly Leaf.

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
} catch (err) {
	console.error(`Node.js version fetch error: ${err.name}: ${err.message}`);
};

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
} catch (err) {
	console.error(`Go version fetch error: ${err.name}: ${err.message}`);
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
} catch (err) {
	console.error(`Zig version fetch error: ${err.name}: ${err.message}`);
};
