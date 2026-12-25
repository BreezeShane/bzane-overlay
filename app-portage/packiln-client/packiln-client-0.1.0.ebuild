# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="PacKiln Gentoo binary package build client"
HOMEPAGE="https://github.com/BreezeShane/PacKiln"
SRC_URI="https://github.com/BreezeShane/PacKiln/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"
S="${WORKDIR}/PacKiln-${PV}"

LICENSE="GPL-3+"
SLOT="0"
KEYWORDS="~amd64"

RDEPEND="
	app-admin/sudo
	app-crypt/gnupg
	app-portage/getuto
	app-shells/bash
	net-misc/openssh
	net-misc/rsync
	sys-apps/coreutils
	sys-apps/findutils
	sys-apps/grep
	sys-apps/portage
	sys-apps/sed
"
src_compile() { :; }

src_install() {
	emake DESTDIR="${D}" install-client
	einstalldocs
}

pkg_postinst() {
	elog "Each user should run packiln-init-config without sudo,"
	elog "then edit the generated configuration before using PacKiln Client."
	elog "Existing configurations will not be overwritten."
}
