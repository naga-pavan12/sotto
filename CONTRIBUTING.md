# Contributing to Sotto

Thanks for your interest! Sotto is MIT-licensed; by contributing you agree your
work is released under the same license. No CLA required.

## Clean-room rule

Sotto is an independent implementation. Do not paste code, model weights, or
decompiled material from any proprietary product into this repository. The
behavioural research notes in `docs/krisp-architecture.md` describe observed
behaviour only, and were used to inform our own, independent design.

## Development

- `denoiser/` — Rust static library wrapping DeepFilterNet3 (C ABI).
- `driver/` — C++ HAL audio-server plug-in (libASPL).
- `app/` — Swift menu-bar app and real-time audio engine.
- `bench/` — Python benchmark + live test harness.

Run `make test` before opening a PR. Each change should follow the existing
test-first pattern.

## Builds and releases

GitHub Actions, all signed with the `APPLE_DEV_CERT_P12` and
`APPLE_DEV_CERT_PASSWORD` secrets (not notarized):

- **Release**: push a tag `v0.2.0` (or run it by hand with a version). Builds,
  signs and publishes `Sotto-<version>.pkg` as a GitHub release.
- **Personal build**: run it on any branch. Same signed `.pkg`, kept as a run
  artifact only; nothing is published. Untick `sign` for an ad-hoc build.

Locally: `make SOTTO_TEAM_ID=<team> driver app`, then
`SIGN_IDENTITY=<cert> scripts/codesign.sh` and `scripts/make_pkg.sh <version>`.
