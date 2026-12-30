# Copyright 1999-2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit systemd

DESCRIPTION="WireGuard Obfuscator is a tool designed to mask WireGuard traffic"
HOMEPAGE="https://github.com/ClusterM/wg-obfuscator"
SRC_URI="https://github.com/ClusterM/wg-obfuscator/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

S="${WORKDIR}/${PN}-${PV}"

LICENSE="GPL-3"
SLOT="0"
KEYWORDS="~amd64 ~arm ~arm64 ~loong ~riscv ~x86"
IUSE="systemd"

src_compile() {
	emake
}

src_install() {
	dobin wg-obfuscator
	dodoc wg-obfuscator.conf
	dodoc README.md
	dodoc LICENSE
	if use systemd
	then
		systemd_dounit wg-obfuscator.service
	else
		newinitd "${FILESDIR}/wg-obfuscator.initd" wg-obfuscator
	fi
	keepdir /etc/wg-obfuscator
	keepdir /var/log/wg-obfuscator
}
