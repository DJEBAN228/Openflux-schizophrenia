#!/bin/sh
set -eu

ROOT=$(CDPATH= cd -- "$(dirname -- "$0")/../.." && pwd)

fail() {
	printf 'FAIL: %s\n' "$*" >&2
	exit 1
}

required_dirs='
.github/workflows
openflux
patches/openflux
files/etc/config
files/etc/init.d
files/etc/uci-defaults
files/usr/bin
files/usr/libexec/openrkn-gateway
luci-app-openrkn-gateway/htdocs/luci-static/resources/view/openrkn-gateway
luci-app-openrkn-gateway/root/usr/share/luci/menu.d
luci-app-openrkn-gateway/root/usr/share/rpcd/acl.d
scripts
tests/cli
tests/health
tests/links
tests/m0
'

required_files='
.gitignore
.github/workflows/ci.yml
Makefile
README.md
SPEC.md
tests/m0/test-layout.sh
'

for rel in $required_dirs; do
	[ -d "$ROOT/$rel" ] || fail "missing directory: $rel"
done

for rel in $required_files; do
	[ -f "$ROOT/$rel" ] || fail "missing file: $rel"
done

grep -Fxq 'PACKAGE_NAME := openrkn-gateway' "$ROOT/Makefile" || fail 'invalid PACKAGE_NAME'
grep -Eq '^PACKAGE_VERSION \?= [0-9]+\.[0-9]+\.[0-9]+([-.][0-9A-Za-z.-]+)?$' "$ROOT/Makefile" || fail 'invalid PACKAGE_VERSION'
grep -Fxq 'check: test' "$ROOT/Makefile" || fail 'check target must depend on test'
grep -Fq 'run: make check' "$ROOT/.github/workflows/ci.yml" || fail 'CI does not run make check'

# Our own sources must stay free of stub and placeholder markers.
# Upstream code under openflux/ and generated directories are exempt.
if grep -RInE \
	--exclude-dir=.git \
	--exclude-dir=dist \
	--exclude-dir=node_modules \
	--exclude-dir=.cache \
	--exclude-dir=coverage \
	--exclude-dir=openflux \
	--exclude=test-layout.sh \
	'TODO|FIXME|XXX|HACK|placeholder|Р·Р°РіР»СѓС€Рє' "$ROOT"; then
	fail 'forbidden markers found in source tree'
fi

printf 'PASS: M0 layout (%s)\n' "$ROOT"

