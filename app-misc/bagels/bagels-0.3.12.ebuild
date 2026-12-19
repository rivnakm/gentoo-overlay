EAPI=8

DISTUTILS_USE_PEP517="hatchling"
PYTHON_COMPAT=( python3_{13..14} )

inherit distutils-r1

MY_PN="Bagels"
DESCRIPTION="Powerful expense tracker that lives in your terminal"
HOMEPAGE="https://github.com/EnhancedJax/Bagels"
SRC_URI="https://github.com/EnhancedJax/${MY_PN}/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64"

distutils_enable_tests pytest

RDEPEND="
    dev-python/aiohappyeyeballs
    dev-python/aiohttp-jinja2
    dev-python/aiohttp
    dev-python/aiosignal
    dev-python/annotated-types
    dev-python/attrs
    dev-python/blinker
    dev-python/click
    dev-python/click-default-group
    dev-python/frozenlist
    dev-python/idna
    dev-python/itsdangerous
    dev-python/linkify-it-py
    dev-python/markdown-it-py
    dev-python/markupsafe
    dev-python/mdit-py-plugins
    dev-python/mdurl
    dev-python/msgpack
    dev-python/multidict
    dev-python/numpy
    dev-python/platformdirs
    dev-python/plotext
    dev-python/propcache
    dev-python/pydantic
    dev-python/pygments
    dev-python/python-dateutil
    dev-python/pyyaml
    dev-python/requests
    dev-python/rich
    dev-python/sqlalchemy
    dev-python/textual
    dev-python/tomli
    dev-python/typing-extensions
    dev-python/uc-micro-py
    dev-python/werkzeug
    dev-python/xdg-base-dirs
    dev-python/yarl
"

S="${WORKDIR}/${MY_PN}-${PV}"