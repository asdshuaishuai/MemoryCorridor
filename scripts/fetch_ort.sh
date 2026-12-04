#!/bin/sh
# Fetch the official ONNX Runtime native library used as a build input by
# adapters/ocr-rs. The library comes from the official onnxruntime 1.31.1
# Python wheel (the native dylib/so/dll is the same MIT-licensed runtime);
# wheels are pinned by SHA-256 so no unverified download enters the build.
#
# Covered:
#   macOS arm64 (macOS 14+), Linux x86_64/aarch64 (manylinux 2.28),
#   Windows x86_64
# Unsupported by the 1.31.1 wheel distribution:
#   macOS x86_64 (no wheel), Windows arm64 (no wheel).
#
# The runtime is not vendored in git. build.rs embeds this file into the
# adapter; models live in adapters/ocr-rs/models (Apache-2.0) and are also
# embedded at compile time.
set -eu

VERSION=1.31.1
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DEST="$ROOT/adapters/ocr-rs/runtime"
OS="$(uname -s)"
ARCH="$(uname -m)"

case "$OS:$ARCH" in
  Darwin:arm64)
    PKG="onnxruntime-$VERSION-cp311-cp311-macosx_14_0_arm64.whl"
    SHA="60b6b69bfe580eab576cacc5d132a0e9cf2a37fcfd18d46dd191042b1d1ed0d7"
    URL="https://files.pythonhosted.org/packages/fa/44/e9e04a60f726d16ba3abe30ab267e1569e061f7f6f0e175ee103661e1780/$PKG"
    LIB="libonnxruntime.dylib"
    ;;
  Darwin:x86_64)
    echo "unsupported arch: macOS x86_64 (ONNX Runtime $VERSION has no x86_64 macOS wheel)" >&2
    exit 1
    ;;
  Linux:x86_64)
    PKG="onnxruntime-$VERSION-cp311-cp311-manylinux_2_28_x86_64.whl"
    SHA="5752bd508126ae7c49894d3b9d2e83f0c3d487319246d04c444b393308d7ad7f"
    URL="https://files.pythonhosted.org/packages/b4/1d/0f85ee31a3d93f2243a5cc29252becf858f53ac5cfa6c9c15d9ffe107eea/$PKG"
    LIB="libonnxruntime.so"
    ;;
  Linux:aarch64|Linux:arm64)
    PKG="onnxruntime-$VERSION-cp311-cp311-manylinux_2_28_aarch64.whl"
    SHA="da05378364c44d4407e463982d2bf8d5e4cfea873283757e48beeb41df97b7f3"
    URL="https://files.pythonhosted.org/packages/02/ee/b173a49293b146b54bd057bf8681a015aef764d8f56d999ad8c6e53ab18d/$PKG"
    LIB="libonnxruntime.so"
    ;;
  MINGW*:x86_64|MSYS*:x86_64|CYGWIN*:x86_64)
    PKG="onnxruntime-$VERSION-cp311-cp311-win_amd64.whl"
    SHA="c3d91b5de31e2fc82d71bd65b2b22bddee8b49057a3a36338e9a868e0ea90c05"
    URL="https://files.pythonhosted.org/packages/69/82/2e2bf967ade9567d77c307533566ef56a19c32e2114fc062a405703def88/$PKG"
    LIB="onnxruntime.dll"
    ;;
  *)
    echo "unsupported platform: $OS/$ARCH (covered: macOS arm64, Linux x86_64/aarch64, Windows x86_64)" >&2
    exit 1
    ;;
esac

TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT
curl -fsSL -o "$TMP/$PKG" "$URL"
mkdir -p "$DEST"
if [ -z "${PYTHON:-}" ]; then
  if command -v python3 >/dev/null 2>&1; then PYTHON=python3
  elif command -v python >/dev/null 2>&1; then PYTHON=python
  else echo "python3 (or PYTHON=...) is required to extract the wheel" >&2; exit 1
  fi
fi
command -v "$PYTHON" >/dev/null 2>&1 || { echo "python executable not found: $PYTHON" >&2; exit 1; }
"$PYTHON" - "$TMP/$PKG" "$SHA" "$DEST" "$LIB" <<'PY'
import hashlib
import os
import sys
import zipfile

wheel, expected, dest_dir, library = sys.argv[1:]
data = open(wheel, "rb").read()
actual = hashlib.sha256(data).hexdigest()
if actual != expected:
    raise SystemExit("sha256 mismatch: expected %s, got %s" % (expected, actual))
with zipfile.ZipFile(wheel) as archive:
    names = [
        name for name in archive.namelist()
        if "pybind" not in name and name.rsplit("/", 1)[-1].startswith(
            ("libonnxruntime.", "libonnxruntime.so", "onnxruntime.dll")
        )
    ]
    if not names:
        raise SystemExit("no ONNX Runtime library in " + wheel)
    # Prefer the unversioned name when the wheel has both; the adapter loads the
    # exact file next to it or the bytes embedded at build time.
    names.sort(key=lambda name: (len(name.rsplit("/", 1)[-1]), name))
    source = names[0]
    target = os.path.join(dest_dir, library)
    with open(target, "wb") as output:
        output.write(archive.read(source))
    os.chmod(target, 0o755)
    print("ok: %s (from %s)" % (target, source))
PY
