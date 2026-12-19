# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

ECM_TEST="true"
KDE_ORG_CATEGORY="utilities"
KFMIN=6.29.0
QTMIN=6.11.0
inherit ecm kde.org

DESCRIPTION="Modern and fast terminal emulator built on libghostty-vt and KDE Frameworks"
HOMEPAGE="https://invent.kde.org/utilities/kwi"

LICENSE="|| ( GPL-2 GPL-3 ) || ( LGPL-2.1 LGPL-3 )"
SLOT="6"
IUSE="+kpart"

COMMON_DEPEND="
	>=dev-libs/kirigami-addons-1.11:6
	>=dev-libs/libghostty-vt-1.0.1:=
	>=dev-qt/qtbase-${QTMIN}:6[concurrent,dbus,gui,network,widgets]
	>=dev-qt/qtdeclarative-${QTMIN}:6
	>=dev-qt/qtshadertools-${QTMIN}:6
	>=dev-qt/qtsvg-${QTMIN}:6
	>=kde-frameworks/kcolorscheme-${KFMIN}:6
	>=kde-frameworks/kconfig-${KFMIN}:6
	>=kde-frameworks/kcoreaddons-${KFMIN}:6
	>=kde-frameworks/kdbusaddons-${KFMIN}:6
	>=kde-frameworks/kguiaddons-${KFMIN}:6
	>=kde-frameworks/ki18n-${KFMIN}:6
	>=kde-frameworks/kio-${KFMIN}:6
	>=kde-frameworks/kirigami-${KFMIN}:6
	>=kde-frameworks/kitemmodels-${KFMIN}:6
	>=kde-frameworks/knotifications-${KFMIN}:6
	>=kde-frameworks/kpty-${KFMIN}:6
	>=kde-frameworks/kwindowsystem-${KFMIN}:6
	>=dev-libs/kirigami-app-components-1.1:6
"
DEPEND="${COMMON_DEPEND}
	kpart? (
		>=kde-frameworks/kiconthemes-${KFMIN}:6
		>=kde-frameworks/kparts-${KFMIN}:6
		>=kde-frameworks/kwidgetsaddons-${KFMIN}:6
		>=kde-frameworks/kxmlgui-${KFMIN}:6
	)
"
RDEPEND="${DEPEND}"
BDEPEND="
	>=dev-qt/qttools-${QTMIN}:6[linguist]
	test? ( sys-apps/dbus )
"

src_configure() {
	local mycmakeargs=(
		-DBUILD_KPART=$(usex kpart)
	)

	ecm_src_configure
}

pkg_postinst() {
	xdg_icon_cache_update
}

pkg_postrm() {	
	xdg_icon_cache_update
}
