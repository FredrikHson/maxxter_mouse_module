_pkgbase=maxxter-gaming-mouse
pkgname=${_pkgbase}-dkms
pkgver=1
pkgrel=1
pkgdesc="Maxxter bluetooth 3 to 5 button fix"
arch=('x86_64')
url="https://www.example.org/"
license=('GPL2')
depends=('dkms')
conflicts=("${_pkgbase}")
source=('Makefile'
    'maxxter-gaming-mouse.c'
    'dkms.conf')
sha256sums=('c72342cc95ef05c283844d17fc3af3b9368c3277c409482232eef6f28eb21ba0'
            '39b9353d042f94ddd0e82c959d2e71cc6e1c192e71220198ca69cb39af4c3b48'
            '82677c12245a46527b6305d413cbbab3636c8c35f525f49c15e791fec7fa74c7')

package()
{
    # Copy dkms.conf
    install -Dm644 dkms.conf "${pkgdir}"/usr/src/${_pkgbase}-${pkgver}/dkms.conf

    # Set name and version
    sed -e "s/@_PKGBASE@/${_pkgbase}/" \
        -e "s/@PKGVER@/${pkgver}/" \
        -i "${pkgdir}"/usr/src/${_pkgbase}-${pkgver}/dkms.conf

    # Copy sources (including Makefile)
    cp -r Makefile "${pkgdir}"/usr/src/${_pkgbase}-${pkgver}/
    cp -r maxxter-gaming-mouse.c "${pkgdir}"/usr/src/${_pkgbase}-${pkgver}/

}
