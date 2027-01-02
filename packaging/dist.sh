#!/bin/sh
# Builds the release files in dist/: source archive, wheel, sdist and a Windows zip with Python inside.
# ZIG=/path/to/zig PYEMBED=/path/to/python-*-embed-amd64.zip sh packaging/dist.sh
set -eu
cd "$(dirname "$0")/.."
ZIG=${ZIG:-$(command -v zig)}
: "${PYEMBED:?the Windows embeddable Python zip from python.org}"
v=$(sed -n 's/^version = "\(.*\)"/\1/p' pyproject.toml)
export SOURCE_DATE_EPOCH=0
rm -rf dist build lambda_tromp.egg-info
mkdir -p dist/src/lambda-tromp-$v/lambda_tromp dist/win/runtime/lambda_tromp

src=dist/src/lambda-tromp-$v
cp -r LICENSE README.md README.fr.md pyproject.toml lambda.py tests.py exemples.lam images "$src"/
cp lambda_tromp/*.py lambda_tromp/prelude.lam "$src"/lambda_tromp/
tar --sort=name --owner=0 --group=0 --numeric-owner --mtime=@0 --mode=u=rwX,go=rX -C dist/src -cf - lambda-tromp-$v | gzip -9n > dist/lambda-tromp-$v.tar.gz

python3 -B -c 'from setuptools import build_meta as b; b.build_wheel("dist"); b.build_sdist("dist")' > /dev/null

python3 -B -m zipfile -e "$PYEMBED" dist/win/runtime
cp lambda_tromp/*.py lambda_tromp/prelude.lam dist/win/runtime/lambda_tromp/
"$ZIG" cc -target x86_64-windows-gnu -mcpu=x86_64 -municode -Os -s -o dist/win/lambda-tromp.exe packaging/windows/launcher.c
rm -f dist/win/lambda-tromp.pdb
cp LICENSE README.md README.fr.md exemples.lam dist/win/
{ printf 'runtime/ is the official Python distribution, its licence is runtime/LICENSE.txt.\nlambda-tromp.exe contains the mingw-w64 runtime.\n\n'
  cat "$(dirname "$ZIG")"/lib/libc/mingw/COPYING; } > dist/win/LICENCES-TIERS.txt
python3 -B - dist/win dist/lambda-tromp-$v-windows-x86_64.zip <<'PY'
import os, sys, zipfile
src, out = sys.argv[1:]
files = sorted(os.path.relpath(os.path.join(d, f), src) for d, _, names in os.walk(src) for f in names)
with zipfile.ZipFile(out, "w") as z:
    for f in files:
        i = zipfile.ZipInfo(f.replace(os.sep, "/"), (1980, 1, 1, 0, 0, 0))
        i.compress_type = zipfile.ZIP_DEFLATED
        i.external_attr = 0o644 << 16
        with open(os.path.join(src, f), "rb") as h:
            z.writestr(i, h.read())
PY
rm -rf build lambda_tromp.egg-info dist/src dist/win
