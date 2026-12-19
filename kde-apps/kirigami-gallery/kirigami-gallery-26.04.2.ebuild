# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

ECM_HANDBOOK="optional"
ECM_TEST="true"
KFMIN=6.12.0
QTMIN=6.0.0
inherit ecm gear.kde.org

DESCRIPTION="Kirigami component gallery application"
HOMEPAGE="https://invent.kde.org/sdk/kirigami-gallery"

LICENSE="LGPL-2"
SLOT="6"
KEYWORDS="~amd64"
IUSE=""

DEPEND="
    >=dev-qt/qtbase-${QTMIN}:6[gui,widgets,xml]
    >=dev-qt/qtdeclarative-${QTMIN}:6
    >=kde-frameworks/kirigami-${KFMIN}:6
    >=kde-frameworks/kitemmodels-${KFMIN}:6
"
RDEPEND="${DEPEND}"