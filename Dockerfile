FROM ubuntu:20.04
ENV DEBIAN_FRONTEND=noninteractive
RUN \
	apt update && \
	apt install -y apt-utils `# huh??? ` && \
	:
RUN \
	apt install -y \
		autoconf \
		cmake \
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
RUN \
	cmake --version && \
	gcc --version && \
	ldd --version && \
	:

