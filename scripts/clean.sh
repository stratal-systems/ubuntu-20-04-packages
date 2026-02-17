#!/bin/sh

find pkg/ -maxdepth 1 -not -type d -exec rm -f {} \;
rm -rf pkg/*/build
rm -rf pkg/*.changes
rm -rf pkg/*.buildinfo
rm -rf pkg/*.deb
rm -rf pkg/*/debian/*.debhelper.log
rm -rf pkg/*/debian/*.substvars
rm -rf pkg/*/debian/files

