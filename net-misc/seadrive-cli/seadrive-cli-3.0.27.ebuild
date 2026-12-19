# Copyright 2026 Mike Rivnak
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit autotools

DESCRIPTION="Seafile Drive client with FUSE interface, without the GUI"
HOMEPAGE="https://github.com/haiwen/seadrive-fuse/"
SRC_URI="https://github.com/haiwen/seadrive-fuse/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}/seadrive-fuse-${PV}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

# libwebsockets fields used by src/notif-mgr.c only exist with these flags;
# -mbedtls keeps it on the OpenSSL typedefs seadrive already pulls in.
RDEPEND="
	app-crypt/argon2:=
	dev-db/sqlite:3
	dev-libs/glib:2
	dev-libs/jansson:=
	dev-libs/libevent:=
	dev-libs/openssl:=
	net-libs/libsearpc
	net-libs/libwebsockets:=[client,http-proxy,socks5,ssl,-mbedtls]
	net-misc/curl
	sys-apps/util-linux
	sys-fs/fuse:0
	virtual/zlib:=
"
DEPEND="${RDEPEND}"
BDEPEND="virtual/pkgconfig"

src_prepare() {
	default
	eautoreconf
}

src_install() {
	# Upstream's install target also drops unversioned Python bindings into
	# the interpreter's site-packages; only the daemon is wanted here.
	dobin src/seadrive
	dosym seadrive /usr/bin/seadrive-cli
	dodoc README.md
}
