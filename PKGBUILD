# Maintainer: Your Name <your.email@example.com>
pkgname=owl
pkgver=0.1.0
pkgrel=1
pkgdesc="A modern package manager and configuration system for Arch Linux"
arch=('x86_64' 'i686' 'armv7h' 'aarch64')
url="https://github.com/wobbat/owl"
license=('MIT')
depends=()
makedepends=('go')
options=('!debug')
source=("$pkgname::git+$url.git")
sha256sums=('SKIP')

build() {
    cd "$pkgname"
    go build -o owl cmd/owl/main.go
}

package() {
    cd "$pkgname"

    # Install main binary
    install -Dm755 owl "$pkgdir/usr/bin/owl"

    # Install shell completions
    install -Dm644 completions/bash "$pkgdir/usr/share/bash-completion/completions/owl"
    install -Dm644 completions/zsh "$pkgdir/usr/share/zsh/site-functions/_owl"
    install -Dm644 completions/fish "$pkgdir/usr/share/fish/vendor_completions.d/owl.fish"

    # Install man page
    install -Dm644 doc/owl.8 "$pkgdir/usr/share/man/man8/owl.8"

    # Install documentation
    install -Dm644 README.md "$pkgdir/usr/share/doc/owl/README.md"

    # Install license if present
    if [ -f LICENSE ]; then
        install -Dm644 LICENSE "$pkgdir/usr/share/licenses/owl/LICENSE"
    fi
}