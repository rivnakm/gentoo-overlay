EAPI=8

DISTUTILS_USE_PEP517="poetry"
PYTHON_COMPAT=( python3_{11..14} )

inherit distutils-r1

DESCRIPTION="Python module for accessing XDG Base Directory paths, simplifying handling of user cache, configuration, and data files"
HOMEPAGE="https://github.com/srstevenson/xdg-base-dirs"
SRC_URI="https://github.com/srstevenson/${PN}/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="ISC"
SLOT="0"
KEYWORDS="~amd64"

distutils_enable_tests pytest
