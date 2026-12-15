# Copyright 1999-2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8
RUST_MIN_VER=1.99.1
inherit git-r3 cargo
DESCRIPTION="Super Speedy Syslog Searcher (s4) is a no-setup command-line tool to search and merge varying log messages from varying log files, sorted by datetime."
HOMEPAGE="https://crates.io/crates/super-speedy-syslog-searcher/"
EGIT_REPO_URI="https://github.com/jtmoon79/super-speedy-syslog-searcher.git"
#S="${WORKDIR}/${P}"
LICENSE="MIT"
SLOT="0"
KEYWORDS=""
IUSE=""
#RESTRICT="strip"

# Run-time dependencies.
#RDEPEND=""

# Build-time dependencies that need to be binary compatible with the system.
#DEPEND="${RDEPEND}"

# Build-time dependencies that are executed during the emerge process.
#BDEPEND=""

src_unpack() {
	git-r3_src_unpack
	cd ${S}
	cargo_live_src_unpack
}

#src_configure() {
#}

#src_compile() {
#}

#src_install() {
#}
