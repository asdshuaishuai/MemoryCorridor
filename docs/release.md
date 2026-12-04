# Native release package

`python3 scripts/release.py` builds `cli`, `mcp` and `web` for the current
MoonBit target and writes a deterministic `tar.gz` package under `dist/`. The
archive contains the native binaries (CLI, MCP and the loopback web server),
the `watch.py` adapter, a fixed selection of documents (`README.md`,
`docs/protocol.md`, `docs/web.md`, `docs/visual-mbtmd.md`, `docs/pack-format.md`,
`docs/wasm.md`, `docs/release.md`, `docs/ci.md`, `docs/memory.md`,
`docs/extending.md`, `docs/ocr.md`), and the project `LICENSE` and `NOTICE` — not the whole
`docs/` tree. The tree ships documentation only: the verification and e2e
scripts that those documents reference (`scripts/verify.sh`,
`scripts/mutation_check.py`, `scripts/*_e2e.py`) live in the source repository,
not in this archive. `manifest.json` records the target, platform,
architecture, size, and SHA-256 of every payload file (the manifest describes itself by the archive checksum);
the adjacent `.sha256` file covers the archive itself.

## Native OCR payload (optional)

When `adapters/ocr-rs/target/release/ocr-adapter` exists, the archive also
carries `bin/ocr-adapter` (`ocr-adapter.exe` on Windows). An embedded build (~50 MB) already contains the
official MIT-licensed ONNX Runtime and the PP-OCRv4 mobile models, so no
external runtime file is shipped. A non-embedded build (~18 MB) ships
`libonnxruntime.dylib` (or the platform `.so`/`.dll`) beside it. Native CLI/MCP
find the sibling automatically, so `scan`/`refresh` can dispatch OCR for
imported PDF/image files without a manual adapter step. A host without the
payload keeps the previous `extraction_required:true` fallback and may still
use `extraction-submit`. License texts: `licenses/onnxruntime-MIT.txt`,
`licenses/ppocr-Apache-2.0.txt`.

The package is built for the host where the command runs. Cross-compilation is
not implied: a Linux package requires a MoonBit toolchain and native compiler
for that target. Use `--skip-build` only when the matching binaries
already exist under `_build/<target>/debug/build/`.

CI produces the Linux artifact from the same script: the Ubuntu job uploads
`memorycorridor-native-linux` (first green run 41050582660, 2026-10-30).

## Embedded-runtime face (续二十四)

Every archive now also carries the self-carried-WASM-runtime form as a
first-class deliverable, not just a test artifact:

- `wasm/wasipure.wasm` — the whole engine (all operations, line protocol,
  host-free by design), always built and included.
- `bin/corridor-wedge` — the ~120-line native WasmEdge host that runs it. It is
  included when the build host had the runtime to compile it (`WASMEDGE_PREFIX`
  set); CI's Ubuntu job installs WasmEdge, so the Linux artifact ships it.
- `scripts/fetch_wasmedge.sh` + `scripts/build_wedge_host.sh` — pinned acquisition
  and rebuild of the host.

The three pieces — `corridor-wedge` + `wasm/wasipure.wasm` + `libwasmedge` — are a
complete MemoryCorridor service that needs neither Python nor a preinstalled wasm
CLI. `libwasmedge` (~176 MB) is deliberately NOT folded into the tarball: it is an
Apache-2.0 product of its own with its own channel, and `fetch_wasmedge.sh` pins it
by checksum (darwin arm64 + linux x86_64 verified; other arches fail loudly rather
than shipping an unpinned blob). Unlike the optional OCR runtime payload, which
is copied from an already-built local artifact, `libwasmedge` remains a pinned
fetch rather than a vendored blob.
Windows packaging was removed with the Windows platform branches when the
project moved to WASM-runtime delivery (`docs/wasm.md`); each archive's
manifest records its own platform and architecture.

```sh
python3 scripts/release.py --output dist
tar -xzf dist/memorycorridor-*.tar.gz
./bin/memorycorridor-web /path/to/vault --port 8768
python3 scripts/watch.py /path/to/vault --cli ./bin/memorycorridor-cli --once
```

The release archive is byte-for-byte stable for the same inputs. The release
smoke test is part of `scripts/verify.sh`.

## Self-carried WASM runtime alternative (no native toolchain needed)

Beyond the native archive, the engine ships a runtime-embedded form:
`_build/wasm/debug/build/wasipure/wasipure.wasm` (the whole engine, 94 ops,
line protocol, host-free by design) + `corridor-wedge` (`scripts/build_wedge_host.sh`,
an ~120-line C host linking WasmEdge) + WasmEdge >= 0.18 `libwasmedge`.
Those three artifacts are a complete MemoryCorridor service on any machine
with the library — no Python, no wasmtime install. `docs/wasm.md` covers the
CLI shape and the dual-runtime verification (wasmtime, WasmEdge CLI, and the
embedded host all run the same suite in CI). We deliberately do not fold the
~60 MB runtime library into the release tarball: it is an Apache-2.0 product
of its own with its own distribution channel; the archive would balloon and
the checksum pinning (CI workflow) keeps the supply chain explicit.
