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
sha256sums=('3aa5f9b87e75ae99fdc5fa58339f1f7a57cdf426e6e9158f9ee43c849e37d29b'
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
