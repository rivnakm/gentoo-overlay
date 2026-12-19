# Copyright 2026 Mike Rivnak
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit git-r3 xdg

DESCRIPTION="Wonderbrushed handmade chalky watercolor icon theme for KDE"
HOMEPAGE="https://github.com/Bhavneeth-Games/Wonderbrushed"

EGIT_REPO_URI="https://github.com/Bhavneeth-Games/Wonderbrushed.git"
EGIT_BRANCH="main"

LICENSE="CC-BY-SA-4.0"
SLOT="0"
KEYWORDS=""
PROPERTIES="live"

DOCS=( README.md CREDITS.txt )

src_install() {
	# Install only the icon directories declared in index.theme's
	# Directories=. Ship just the final *.png icons; drop the Krita /
	# Designer source files (*.kra, *.af) and editor backups (*.png~,
	# *.kra~, *.af~lock~) that upstream keeps in-tree.
	local top f pngdir
	for top in apps categories devices mimetypes places status; do
		while IFS= read -r -d '' f; do
			# Sanitize the basename: gtk-update-icon-cache refuses to build a
			# valid cache when an icon name contains whitespace or non-ASCII
			# bytes, which upstream ships (apps/Blue Discover.png,
			# places/Power⁄Session.png).
			pngdir="${f%/*}"
			# printf '%s' strips basename's trailing newline so tr (which in
			# -c mode rewrites every disallowed *byte*) does not emit a
			# trailing underscore.
			newpng="$(printf '%s' "$(LC_ALL=C basename "${f}")" | tr -c 'A-Za-z0-9._+-' '_')"
			insinto "/usr/share/icons/Wonderbrushed/${pngdir}"
			newins "${S}/${f}" "${newpng}"
		done < <(cd "${S}" && find "${top}" -type f -name '*.png' -print0)
	done

	insinto /usr/share/icons/Wonderbrushed
	doins index.theme

	einstalldocs
}
