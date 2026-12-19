EAPI=8

inherit go-module

DESCRIPTION="TUI for viewing logs from journald, auditd, file system, Docker and Podman containers, Compose stacks and Kubernetes pods with support for log highlighting and several filtering modes."
HOMEPAGE="https://github.com/Lifailon/lazyjournal"
LICENSE="MIT"

SRC_URI="
    ${P}-vendor.tar.xz
    https://github.com/Lifailon/${PN}/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz
"

SLOT="0"
KEYWORDS="~amd64"

BDEPEND="
    dev-lang/go
"

src_compile() {
    ego build
}

src_install() {
    dobin lazyjournal
}