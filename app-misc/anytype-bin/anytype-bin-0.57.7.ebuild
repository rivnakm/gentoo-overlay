# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

MY_PN="Anytype"

inherit chromium-2 desktop

DESCRIPTION="Local-first, end-to-end encrypted workspace for notes, knowledge and projects"
HOMEPAGE="
	https://anytype.io/
	https://github.com/anyproto/anytype-ts
"
SRC_URI="
	https://github.com/anyproto/anytype-ts/releases/download/v${PV}/anytype-${PV}.tar.gz -> ${P}.tar.gz
"
S="${WORKDIR}/anytype-${PV}"

# Not an SPDX license; see licenses/ASAL-1.0.
LICENSE="ASAL-1.0"
SLOT="0"
KEYWORDS="-* ~amd64"

RESTRICT="bindist mirror splitdebug strip"

RDEPEND="
	>=app-accessibility/at-spi2-core-2.46.0:2
	app-crypt/libsecret
	dev-libs/expat
	dev-libs/glib:2
	dev-libs/nspr
	dev-libs/nss
	media-libs/alsa-lib
	media-libs/mesa[gbm(+)]
	net-print/cups
	sys-apps/dbus
	sys-libs/glibc
	virtual/libudev:=
	x11-libs/cairo
	x11-libs/gdk-pixbuf:2
	x11-libs/gtk+:3
	x11-libs/libdrm
	x11-libs/libnotify
	x11-libs/libX11
	x11-libs/libxcb
	x11-libs/libXcomposite
	x11-libs/libXdamage
	x11-libs/libXext
	x11-libs/libXfixes
	x11-libs/libXrandr
	x11-libs/libXScrnSaver
	x11-libs/libXtst
	x11-libs/libxkbcommon
	x11-libs/pango
	x11-misc/xdg-utils
"
IDEPEND="
	dev-util/desktop-file-utils
	dev-util/gtk-update-icon-cache
"

QA_PREBUILT="opt/${MY_PN}/*"

src_configure() {
	default
	chromium_suid_sandbox_check_kernel_config
}

src_install() {
	local dir="/opt/${MY_PN}" size

	dodir "${dir}"
	cp -a "${S}/." "${ED}${dir}/" || die

	# Electron refuses to start without a usable sandbox: either unprivileged
	# user namespaces, or a root-owned SUID helper.
	fowners root:root "${dir}/chrome-sandbox"
	fperms 4755 "${dir}/chrome-sandbox"

	# cp -a keeps upstream modes, but be explicit about the entrypoints.
	fperms 0755 "${dir}/anytype" "${dir}/chrome_crashpad_handler" \
		"${dir}/resources/app.asar.unpacked/dist/anytypeHelper" \
		"${dir}/resources/app.asar.unpacked/dist/nativeMessagingHost"

	dosym -r "${dir}/anytype" /usr/bin/anytype

	# Upstream ships icons inside the unpacked app resources.
	for size in 16 32 64 128 256 512; do
		newicon -s "${size}" \
			"resources/app.asar.unpacked/electron/img/icons/${size}x${size}.png" \
			anytype.png
	done

	make_desktop_entry "/usr/bin/anytype --ozone-platform-hint=auto %U" Anytype anytype \
		"Utility;Office;Calendar;ProjectManagement;" \
		"StartupWMClass=anytype\nMimeType=x-scheme-handler/anytype;"
}
