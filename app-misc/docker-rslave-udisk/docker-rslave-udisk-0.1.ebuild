# docker-rslave-udisk.ebuild
EAPI=8
DESCRIPTION="Mark /run/media/<user> as rslave for Docker"
SLOT="0"
KEYWORDS="~amd64"
S="${WORKDIR}"

src_install() {
    local user="${MEDIA_USER:-${SUDO_USER}}"
    [[ -n "${user}" && "${user}" != "root" ]] \
        || die "Cannot determine user; set MEDIA_USER in make.conf"

    sed "s|@MEDIA_USER@|${user}|g" \
        "${FILESDIR}/docker-rslave-udisk.in" \
        > "${T}/docker-rslave-udisk"

    doinitd "${T}/docker-rslave-udisk"
}

pkg_postinst() {
    elog "Run: rc-update add docker-rslave-udisk default"
    elog "Then: rc-service docker-rslave-udisk start"
}
