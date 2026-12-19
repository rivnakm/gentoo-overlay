EAPI=8

RUST_MIN_VER="1.82.0"
CRATES=""

inherit cargo

DESCRIPTION="background rust compiler"
HOMEPAGE=""
SRC_URI="
    https://github.com/Canop/bacon/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${P}-crates.tar.xz
"

LICENSE="AGPL-3"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 BSD Boost-1.0 CC0-1.0 ISC MIT MPL-2.0 Unicode-3.0 ZLIB
"
SLOT="0"
KEYWORDS="~amd64"
