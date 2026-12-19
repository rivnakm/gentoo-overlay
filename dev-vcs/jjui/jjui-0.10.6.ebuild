EAPI=8

inherit go-module

DESCRIPTION="jjui is a TUI designed for interacting with the Jujutsu version control system"
HOMEPAGE="https://github.com/idursun/jjui/"
LICENSE="MIT"

SRC_URI="
    ${P}-vendor.tar.xz
    https://github.com/idursun/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
"

SLOT="0"
KEYWORDS="~amd64"

BDEPEND="
	>=dev-lang/go-1.25.0
"

src_compile() {
    ego build ./cmd/jjui
}

src_install() {
    dobin jjui
}
