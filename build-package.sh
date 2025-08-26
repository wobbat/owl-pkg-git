#!/bin/bash

# Script to build the owl package locally for testing

set -e

# Create source tarball
echo "Creating source tarball..."
tar -czf owl-0.1.0.tar.gz \
    --exclude='.git' \
    --exclude='owl-0.1.0.tar.gz' \
    --exclude='build-package.sh' \
    --exclude='PKGBUILD' \
    --exclude='.SRCINFO' \
    --transform 's,^,owl-0.1.0/,' \
    .

# Move tarball to build directory
mkdir -p pkgbuild
mv owl-0.1.0.tar.gz pkgbuild/

# Copy PKGBUILD files
cp PKGBUILD .SRCINFO pkgbuild/

cd pkgbuild

echo "Building package..."
makepkg -f

echo "Package built successfully!"
echo "You can install it with: sudo pacman -U owl-0.1.0-1-x86_64.pkg.tar.zst"