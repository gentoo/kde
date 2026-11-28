# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

ECM_TEST="true"
KDE_VERIFY_SIG=1
KFMIN=6.17.0
QTMIN=6.10.0
inherit ecm kde.org

if [[ ${KDE_BUILD_TYPE} = release ]]; then
	SRC_URI="mirror://kde/unstable/${KDE_ORG_NAME}/${KDE_ORG_NAME}-${PV}.tar.xz"
	if [[ -n ${KDE_VERIFY_SIG} ]]; then
		SRC_URI+=" verify-sig? ( mirror://kde/unstable/${KDE_ORG_NAME}/${KDE_ORG_NAME}-${PV}.tar.xz.sig )"
	fi
	KEYWORDS="~amd64"
fi

DESCRIPTION="Framework providing an emoji dictionary, model, search and basic components"
HOMEPAGE="https://invent.kde.org/libraries/kemoji"

LICENSE="BSD-2 CC0-1.0 FSFAP LGPL-2+ || ( LGPL-2 LGPL-3 ) Unicode-3.0"
SLOT="0/0" # SOVERSION in CMakeLists.txt

IUSE="qml"

DEPEND="
	>=dev-qt/qtbase-${QTMIN}:6[concurrent,gui]
	>=kde-frameworks/ki18n-${KFMIN}:6
	qml? (
		>=dev-qt/qtdeclarative-${QTMIN}:6
		>=kde-frameworks/kirigami-${KFMIN}:6
	)
"
RDEPEND="${DEPEND}"

src_configure() {
	local mycmakeargs=(
		-DKEMOJI_USE_QML=$(usex qml)
		-DKEMOJI_BUILD_EXAMPLES=OFF
	)
	ecm_src_configure
}
