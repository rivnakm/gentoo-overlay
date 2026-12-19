# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="Static analysis engine for semantic code pattern matching (Semgrep fork)"
HOMEPAGE="
	https://www.opengrep.dev/
	https://github.com/opengrep/opengrep
"

# Upstream publishes one fully static executable per platform. Both are
# downloaded under the same name so the arch-specific choice stays confined
# to SRC_URI.
SRC_URI="
	amd64? ( https://github.com/opengrep/opengrep/releases/download/v${PV}/opengrep_linux_x86 -> ${P}
	)
	arm64? ( https://github.com/opengrep/opengrep/releases/download/v${PV}/opengrep_linux_aarch64 -> ${P}
	)
"

# The distfiles are bare executables, not archives, so unpack leaves nothing
# in ${WORKDIR}/${P}. Work directly in ${WORKDIR}.
S="${WORKDIR}"

LICENSE="LGPL-2.1"
SLOT="0"

KEYWORDS="-* ~amd64 ~arm64"

RESTRICT="bindist mirror splitdebug strip"

QA_PREBUILT="usr/bin/opengrep"

src_install() {
	newbin "${DISTDIR}/${P}" opengrep
}
