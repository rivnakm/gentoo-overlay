EAPI=8

inherit cargo

DESCRIPTION="cargo, make me a project"
HOMEPAGE=""
SRC_URI="
    cargo-generate-0.23.8-crates.tar.xz
    https://github.com/cargo-generate/${PN}/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
"

LICENSE="|| ( Apache-2.0 MIT )"
# Dependent crate licenses
LICENSE+=" Apache-2.0 BSD-2 BSD CC0-1.0 MIT MPL-2.0 MPL-2.0 Unicode-3.0"
SLOT="0"
KEYWORDS="~amd64"
