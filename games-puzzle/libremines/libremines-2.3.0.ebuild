EAPI=8

inherit cmake desktop xdg

MY_PN="LibreMines"
DESCRIPTION="A Free/Libre and Open Source Software Qt based Minesweeper"
HOMEPAGE="https://bollos00.github.io/LibreMines/"
SRC_URI="
    https://github.com/Bollos00/${MY_PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

S="${WORKDIR}/${MY_PN}-${PV}"