# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

MY_PN="Paseo"

inherit chromium-2 desktop

DESCRIPTION="Desktop app and CLI for orchestrating coding agents"
HOMEPAGE="
	https://paseo.sh/
	https://github.com/getpaseo/paseo
"
SRC_URI="
	https://github.com/getpaseo/paseo/releases/download/v${PV}/${MY_PN}-${PV}-x64.tar.gz -> ${P}.tar.gz
"
S="${WORKDIR}/${MY_PN}-${PV}-x64"

LICENSE="Apache-2.0"
SLOT="0"
KEYWORDS="-* ~amd64"

RESTRICT="bindist mirror splitdebug strip"

BDEPEND="dev-util/patchelf"

RDEPEND="
	>=app-accessibility/at-spi2-core-2.46.0:2
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/mesa[gbm(+)]
	net-print/cups
	sys-apps/dbus
	sys-apps/util-linux
	sys-libs/glibc
	virtual/libudev:=
	virtual/zlib:=
	x11-libs/cairo
	x11-libs/gdk-pixbuf:2
	x11-libs/gtk+:3
	x11-libs/libdrm
	x11-libs/libX11
	x11-libs/libxcb
	x11-libs/libXcomposite
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXrandr
	x11-libs/libXrender
	x11-libs/libxkbcommon
	x11-libs/pango
	x11-misc/xdg-utils
"
IDEPEND="
	dev-util/desktop-file-utils
	dev-util/gtk-update-icon-cache
"

QA_PREBUILT="opt/${MY_PN}/*"

src_prepare() {
	default

	# glibc-only build: these musl addons are never selected at runtime and
	# would pull an unresolvable libc.so soname into the installed image.
	rm -f resources/app.asar.unpacked/node_modules/@msgpackr-extract/msgpackr-extract-linux-x64/*.musl.node || die

	# Upstream RUNPATH has a trailing empty (current directory) component.
	patchelf --set-rpath '$ORIGIN' \
		resources/app.asar.unpacked/node_modules/sherpa-onnx-linux-x64/sherpa-onnx.node || die
}

src_configure() {
	default
	chromium_suid_sandbox_check_kernel_config
}

src_install() {
	local dir="/opt/${MY_PN}"

	dodir "${dir}"
	cp -a "${S}/." "${ED}${dir}/" || die

	# Electron refuses to start without a usable sandbox: either unprivileged
	# user namespaces, or a root-owned SUID helper.
	fowners root:root "${dir}/chrome-sandbox"
	fperms 4755 "${dir}/chrome-sandbox"

	# cp -a keeps upstream modes, but be explicit about the entrypoints.
	fperms 0755 "${dir}/Paseo" "${dir}/Paseo.bin" \
		"${dir}/chrome_crashpad_handler" \
		"${dir}/resources/bin/paseo"

	# Desktop launcher, as shipped by the upstream binary packages.
	dosym -r "${dir}/Paseo" /usr/bin/Paseo
	# Bundled CLI (daemon and agent orchestration).
	dosym -r "${dir}/resources/bin/paseo" /usr/bin/paseo

	newicon -s 512 resources/icon.png paseo.png

	make_desktop_entry "/usr/bin/Paseo %U" Paseo paseo "Development;IDE;" \
		"StartupWMClass=Paseo\nMimeType=x-scheme-handler/paseo;"
}
