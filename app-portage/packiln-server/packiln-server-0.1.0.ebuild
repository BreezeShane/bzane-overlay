# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="PacKiln Gentoo binary package build server"
HOMEPAGE="https://github.com/BreezeShane/PacKiln"
SRC_URI="https://github.com/BreezeShane/PacKiln/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/PacKiln-${PV}"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	app-arch/tar
	app-arch/xz-utils
	app-shells/bash
	net-misc/curl[ssl]
	net-misc/openssh
	net-misc/rsync
	sys-apps/bubblewrap
	sys-apps/coreutils
	sys-apps/findutils
	sys-apps/gawk
	sys-apps/grep
	sys-apps/sed
	sys-apps/util-linux
"
src_compile() { :; }

src_install() {
	emake DESTDIR="${D}" install-server
	einstalldocs
}

pkg_postinst() {
	elog "Edit /etc/packiln/config, then run packiln-install manually."
	elog "Configure SSH access and synchronization directory permissions."
	elog "Stage3, signing keys and build data are not initialized during installation."
}
