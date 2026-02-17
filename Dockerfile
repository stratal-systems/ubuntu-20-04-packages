FROM ubuntu:20.04
ENV DEBIAN_FRONTEND=noninteractive
RUN \
	apt update && \
	apt install -y apt-utils `# huh??? ` && \
	:
RUN \
	apt install -y \
		autoconf \
		debhelper \
		gcc \
		git \
		git-annex \
		gpg \
		libcurl4-openssl-dev \
		libtool \
		lintian \
		make \
		zlib1g-dev \
		&& \
	:

# Need new cmake for hdf5
#
# CMake Error at CMakeLists.txt:30 (cmake_minimum_required):
#  CMake 3.26 or higher is required.  You are running version 3.16.3

RUN \
	apt install -y wget && \
	wget https://github.com/Kitware/CMake/releases/download/v4.2.3/cmake-4.2.3-linux-x86_64.tar.gz && \
	tar -h -zxf cmake-4.2.3-linux-x86_64.tar.gz --strip-components=1 -C /usr && \
	rm cmake-4.2.3-linux-x86_64.tar.gz && \
	:

RUN \
	cmake --version && \
	gcc --version && \
	ldd --version && \
	:

