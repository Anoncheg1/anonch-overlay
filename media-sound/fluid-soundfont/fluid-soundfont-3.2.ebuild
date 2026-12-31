# Copyright 1999-2026 Anoncheg
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION="The Fluid R3 soundfont of jlearman"
HOMEPAGE="https://github.com/pianobooster/fluid-soundfont"
SRC_URI="
	https://github.com/Anoncheg1/fluid-soundfont-fork/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/Anoncheg1/fluid-soundfont-fork/releases/download/v${PV}/FluidR3_GM.sf2
	https://github.com/Anoncheg1/fluid-soundfont-fork/releases/download/v${PV}/FluidR3_GS.sf2
"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64"

S="${WORKDIR}/fluid-soundfont-fork-${PV}"

src_unpack() {
	default
	cp "${DISTDIR}/FluidR3_GM.sf2" "${WORKDIR}/" || die
	cp "${DISTDIR}/FluidR3_GS.sf2" "${WORKDIR}/" || die
}

src_install() {
	insinto /usr/share/sounds/sf2
	doins "${WORKDIR}/FluidR3_GM.sf2" "${WORKDIR}/FluidR3_GS.sf2"
	dodoc README.md
}

pkg_postinst() {
	elog "To use this SoundFont with TiMidity++, add to your timidity.cfg:"
	elog "  soundfont /usr/share/sounds/sf2/FluidR3_GS.sf2"
	elog "  soundfont /usr/share/sounds/sf2/FluidR3_GM.sf2"
}

