EAPI=8

DESCRIPTION="flat assembler 1"
HOMEPAGE="https://flatassembler.net/"
LICENSE="fasm"

IUSE="dist"

# Versions are not tagged in the upstream repo
SRC_COMMIT="225ce90e81e69877ab42505f7713e3d3fd531d42"
SRC_URI="
    https://github.com/tgrysztar/${PN}/archive/${SRC_COMMIT}.tar.gz -> ${P}.tar.gz
    dist? (
        amd64? ( https://flatassembler.net/${P}.tgz -> ${PN}-bootstrap-${PV}.tar.gz )
    )
"

SLOT="0"
KEYWORDS="~amd64"
RESTRICT="strip"

S="${WORKDIR}"

pkg_setup() {
    command -v fasm || use dist || die "'dist' USE flag must be enabled to bootstrap fasm"
}

src_unpack() {
    mkdir -p "${P}"
    # sources are made for a case insensitive filesystem, transforming to lowercase
    tar -xzf "${DISTDIR}/${P}.tar.gz" -C "${P}" --strip-components=1 --transform='s/\(.*\)/\L\1/'

    if use dist; then
        mkdir -p "${PN}-bootstrap-${PV}"
        tar -xzf "${DISTDIR}/${PN}-bootstrap-${PV}.tar.gz" -C "${PN}-bootstrap-${PV}" --strip-components=1
    fi

    S="${WORKDIR}/${P}/source"
}

src_compile() {
    FASM="fasm"
    if ! command -v fasm; then
        FASM="${WORKDIR}/${PN}-bootstrap-${PV}/fasm.x64"
    fi

    $FASM linux/x64/fasm.asm
}

src_install() {
    exeinto /usr/bin
    doexe linux/x64/fasm
}