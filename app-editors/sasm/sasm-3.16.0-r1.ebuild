EAPI=8

inherit desktop xdg qmake-utils

MY_PN="SASM"
MY_P="${MY_PN}-${PV}"
DESCRIPTION="Simple crossplatform IDE for NASM, MASM, GAS and FASM assembly languages"
HOME_PAGE="https://dman95.github.io/SASM/"
SRC_URI="https://github.com/rivnakm/SASM/archive/refs/heads/feat/qt6.tar.gz -> ${P}-qt6.tar.gz"
#SRC_URI="https://github.com/Dman95/SASM/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

# Qt 5 deps
# DEPEND="
#     dev-qt/qtcore:5
#     dev-qt/qtgui:5
#     dev-qt/qtnetwork:5
#     dev-qt/qtwidgets:5
# "

# Qt 6 deps
DEPEND="
    dev-qt/qtbase:6[gui,network,widgets]
    dev-qt/qt5compat
"

RDEPEND="
    dev-debug/gdb
    dev-lang/fasm
    dev-lang/nasm
    sys-devel/gcc
"

S="${WORKDIR}/${MY_PN}-feat-qt6"

PATCHES="
    ${FILESDIR}/sasm-remove-vendored-executables-qt6.patch
    ${FILESDIR}/sasm-remove-changelog-qt6.patch
    ${FILESDIR}/sasm-versioned-docdir-qt6.patch
"

src_configure() {
    qmake6 -set VERSION "${PVR}"
    qmake6 -set PREFIX "${EPREFIX}"
    eqmake6
}

src_install() {
    emake INSTALL_ROOT="${D}" install
    einstalldocs
}
