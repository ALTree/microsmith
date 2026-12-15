#! /usr/bin/env bash

(($# > 0)) || { echo "usage: setup-modules.sh [ID]"; exit 2; }

mkdir -p crash/a
mv main_${1}.go crash/
mv a_${1}.go crash/a

cd crash
go mod init crash
echo "replace a_${1} => ./a" >> go.mod

cd a
go mod init a_${1}

cd ..
go get a_${1}
