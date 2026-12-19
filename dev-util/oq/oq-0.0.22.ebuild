EAPI=8

inherit go-module

DESCRIPTION="Terminal OpenAPI Spec viewer"
HOMEPAGE="https://github.com/plutov/oq"
LICENSE="MIT"

SRC_URI="
    ${P}-vendor.tar.xz
    https://github.com/plutov/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
"

SLOT="0"
KEYWORDS="~amd64"

BDEPEND="
    >=dev-lang/go-1.25.1
"

src_compile() {
    ego build
}

src_install() {
    dobin oq
}