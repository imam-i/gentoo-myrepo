# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="This page is a placeholder for Xray"
HOMEPAGE="https://github.com/imam-i/xray-stub/"

if [[ "${PV}" == 9999* ]]; then
	inherit git-r3
	EGIT_REPO_URI="https://github.com/imam-i/xray-stub.git"
else
	SRC_URI="https://github.com/imam-i/xray-stub/archive/refs/tags/${PV}.tar.gz -> ${P}.tar.gz"
	KEYWORDS="~amd64 ~arm64"
	S="${WORKDIR}/xray-stub-${PV}"
fi

LICENSE="MPL-2.0"
SLOT="0"
RDEPEND="
	acct-user/filestub
	acct-group/filestub
	www-servers/caddy"
DEPEND="${RDEPEND}"
BDEPEND=">=dev-lang/go-1.27:="

src_unpack() {
	if [[ "${PV}" == 9999* ]]; then
		git-r3_src_unpack
		pushd "${S}" || die
		ego mod tidy
		popd || die
		go-module_live_vendor
	else
		default
	fi
}

src_prepare() {
	default
}

src_compile() {
	if [[ ${PV} == 9999* ]]; then
		local CUSTOM_VER="$(git rev-parse --short HEAD)"
	else
		local CUSTOM_VER="${PV}"
	fi

	CGO_ENABLED=0 ego build -trimpath -ldflags='-s -w' -o filestub main.go
}

src_install() {
	default

	dobin filestub
	newinitd "${FILESDIR}/filestub.initd" filestub

	insinto /var/lib/http
	insopts -m 0640 -o http -g http
	doins stub-site/*
}
