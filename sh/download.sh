#!/bin/bash
if [ "$(command -v deno 2>/dev/null)" != "" ]; then
	export selectedRuntime="deno run --allow-env --allow-write --allow-net --preload"
elif [ "$(command -v ende 2>/dev/null)" != "" ]; then
	export selectedRuntime="ende run --allow-env --allow-write --allow-net --preload"
elif [ "$(command -v bun 2>/dev/null)" != "" ]; then
	export selectedRuntime="bun run --preload"
elif [ "$(command -v ant 2>/dev/null)" != "" ]; then
	export selectedRuntime="ant --input-type=module --preload"
elif [ "$(command -v node 2>/dev/null)" != "" ]; then
	export selectedRuntime="node --import"
fi

mkdir -p ./cache/archive
$selectedRuntime ./libs/fly-leaf@ltgcgo/loadAsync.mjs ./src/procedures/download.mjs
rm -r ./cache/extracted 2>/dev/null
mkdir -p ./cache/extracted
cd ./cache/extracted
mkdir -p ./ant-amd64
mkdir -p ./ant-arm64
mkdir -p ./bun-amd64
mkdir -p ./bun-arm64
mkdir -p ./deno-amd64
mkdir -p ./deno-arm64
mkdir -p ./ende-amd64
mkdir -p ./ende-arm64
mkdir -p ./go-amd64
mkdir -p ./go-arm64
mkdir -p ./node-amd64
mkdir -p ./node-arm64
mkdir -p ./nodebase-amd64
mkdir -p ./nodebase-arm64
mkdir -p ./porffor-amd64
mkdir -p ./porffor-arm64
mkdir -p ./txiki-amd64
mkdir -p ./txiki-arm64
mkdir -p ./zig-amd64
mkdir -p ./zig-arm64
cd ant-amd64
#unzip -q ../../archive/ant-amd64.zip
cp ../../archive/ant-amd64 ./
chmod +x ant-amd64
cd ..
cd ant-arm64
#unzip -q ../../archive/ant-arm64.zip
cp ../../archive/ant-arm64 ./
chmod +x ant-arm64
cd ..
cd bun-amd64
unzip -q ../../archive/bun-amd64.zip
mv */* .
rmdir * 2>/dev/null
cd ..
cd bun-arm64
unzip -q ../../archive/bun-arm64.zip
mv */* .
rmdir * 2>/dev/null
cd ..
cd deno-amd64
unzip -q ../../archive/deno-amd64.zip
cd ..
cd deno-arm64
unzip -q ../../archive/deno-arm64.zip
cd ..
cd ende-amd64
unzip -q ../../archive/ende-amd64.zip
cd ..
cd ende-arm64
unzip -q ../../archive/ende-arm64.zip
cd ..
cd go-amd64
tar zxf ../../archive/go-amd64.tar.gz
mv */* .
rmdir * 2>/dev/null
rm -r test
cd ..
cd go-arm64
tar zxf ../../archive/go-arm64.tar.gz
mv */* .
rmdir * 2>/dev/null
rm -r test
cd ..
cd node-amd64
tar Jxf ../../archive/node-amd64.tar.xz
mv */* .
rmdir * 2>/dev/null
cd ..
cd node-arm64
tar Jxf ../../archive/node-arm64.tar.xz
mv */* .
rmdir * 2>/dev/null
cd ..
cd nodebase-amd64
tar Jxf ../../archive/nodebase-amd64.tar.xz
mv */* .
rmdir * 2>/dev/null
cd ..
cd nodebase-arm64
tar Jxf ../../archive/nodebase-arm64.tar.xz
mv */* .
rmdir * 2>/dev/null
cd ..
cd porffor-amd64
tar zxf ../../archive/porffor-amd64.tar.gz
cd ..
cd porffor-arm64
tar zxf ../../archive/porffor-arm64.tar.gz
cd ..
cd txiki-amd64
brotli -dc ../../archive/txiki-amd64.br > tjs
chmod +x tjs
cd ..
cd txiki-arm64
brotli -dc ../../archive/txiki-arm64.br > tjs
chmod +x tjs
cd ..
cd zig-amd64
tar Jxf ../../archive/zig-amd64.tar.xz
mv */* .
rmdir * 2>/dev/null
cd ..
cd zig-arm64
tar Jxf ../../archive/zig-arm64.tar.xz
mv */* .
rmdir * 2>/dev/null
cd ..
cd ../..
exit
