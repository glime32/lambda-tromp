EAPI=8

DISTUTILS_USE_PEP517=setuptools
PYTHON_COMPAT=( python3_{12..14} )
inherit distutils-r1

DESCRIPTION="Lambda calculus interpreter that draws its terms as Tromp diagrams"
HOMEPAGE="https://github.com/glime32/lambda-tromp"
SRC_URI="https://github.com/glime32/lambda-tromp/releases/download/v${PV}/${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

python_test() {
	"${EPYTHON}" tests.py || die
}
