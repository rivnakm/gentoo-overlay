EAPI=8

MY_GIT_COMMIT="872cc5ff178a698f976b0d50570c4d0738dfd92d"

inherit go-module

DESCRIPTION="Terminal Markdown-based shapeless workflow builder"
HOMEPAGE="https://boolean-maybe.github.io/tiki/"
LICENSE="Apache-2.0"

SRC_URI="
    ${P}-vendor.tar.xz
    https://github.com/boolean-maybe/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
"

SLOT="0"
KEYWORDS="~amd64"

BDEPEND="
    >=dev-lang/go-1.25.0
"

src_compile() {
	local MY_BUILD_DATE=$(date -u +"%Y-%m-%dT%H:%M:%SZ")
	local MY_GO_LDFLAGS=(
		-X github.com/boolean-maybe/tiki/config.Version=$PV
		-X github.com/boolean-maybe/tiki/config.GitCommit=$MY_GIT_COMMIT
		-X github.com/boolean-maybe/tiki/config.BuildDate=$MY_BUILD_DATE)

	ego build $(MY_GO_LDFLAGS) -o bin/tiki .
}

src_install() {
    dobin bin/tiki
}
