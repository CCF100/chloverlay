# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8
inherit git-r3 kernel-build
DESCRIPTION="Radxa Linux kernel tree"
HOMEPAGE="https://radxa.com"
EGIT_REPO_URI="https://github.com/radxa/kernel.git"
EGIT_BRANCH="linux-${PV}"
#S="${WORKDIR}/${P}"
LICENSE="GPL-2"
SLOT="0"
KEYWORDS="~arm64"
IUSE=""
#RESTRICT="strip"

# Run-time dependencies.
#RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system.
#DEPEND="${RDEPEND}"

# Build-time dependencies that are executed during the emerge process.
#BDEPEND="virtual/pkgconfig"

#src_unpack() {
#}

src_prepare() {
        cp -v arch/arm64/configs/radxa_qcom_7_3_defconfig ${S}/.config
	default
}

#src_configure() {
#}

#src_compile() {
#}

#src_install() {
#}
