# Copyright 2026 Mike Rivnak
# Distributed under the terms of the GNU General Public License v2

EAPI=8

ECM_TEST="true"
KFMIN=6.0.0
QTMIN=6.5.0
inherit ecm

DESCRIPTION="Kate plugin to interface with WakaTime"
HOMEPAGE="https://github.com/Tatsh/kate-wakatime"
SRC_URI="https://github.com/Tatsh/kate-wakatime/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="6"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

COMMON_DEPEND="
	>=dev-qt/qtbase-${QTMIN}:6[gui,network,widgets]
	>=kde-frameworks/kcoreaddons-${KFMIN}:6
	>=kde-frameworks/ki18n-${KFMIN}:6
	>=kde-frameworks/ktexteditor-${KFMIN}:6
"
DEPEND="${COMMON_DEPEND}"
RDEPEND="${COMMON_DEPEND}
	dev-util/wakatime-cli
"
BDEPEND="
	>=kde-frameworks/extra-cmake-modules-${KFMIN}
	test? ( >=dev-qt/qtbase-${QTMIN}:6[test] )
"

src_install() {
	ecm_src_install
	einstalldocs
}
