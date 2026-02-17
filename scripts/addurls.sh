#!/bin/sh

git annex addurl --relaxed --raw \
	https://github.com/HDFGroup/hdf5/archive/refs/tags/2.0.0.tar.gz \
	--file \
	./pkg/libhdf5-static-pic/upstream/github.com_HDFGroup_hdf5_archive_refs_tags_2.0.0.tar.gz 

git annex addurl --relaxed --raw \
	https://mirror.clientvps.com/gnu/gsl/gsl-2.5.tar.gz \
	--file \
	pkg/libgsl-static-pic/upstream/gsl-2.5.tar.gz

#git annex addurl --no-check-gitignore --relaxed --raw \
#	https://github.com/Kitware/CMake/releases/download/v4.2.3/cmake-4.2.3-linux-x86_64.tar.gz \
#	--file \
#	bindep/cmake-4.2.3-linux-x86_64.tar.gz 

git annex get .

