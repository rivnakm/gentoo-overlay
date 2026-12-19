EAPI=8

inherit go-module

DESCRIPTION="Command line client for the Woodpecker continuous integration server."
HOMEPAGE="https://woodpecker-ci.org"
LICENSE="Apache-2.0"

SRC_URI="
    woodpecker-${PV}-vendor.tar.xz
    https://github.com/woodpecker-ci/woodpecker/archive/refs/tags/v${PV}.tar.gz -> woodpecker-${PV}.tar.gz
"

SLOT="0"
KEYWORDS="~amd64"

BDEPEND="
	>=dev-lang/go-1.26.0
"

S="${WORKDIR}/woodpecker-${PV}"

src_compile() {
    ego build -o woodpecker-cli ./cmd/cli
}

src_install() {
    dobin woodpecker-cli
}