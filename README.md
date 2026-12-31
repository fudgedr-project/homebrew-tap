# fudgedr Homebrew tap

Homebrew formulae for [fudgedr](https://github.com/fudgedr-project/fudgedr) —
disaster recovery for applications deployed with [uncloud](https://www.uncloud.run).

## Install `fudgectl`

Recommended direct install:

```sh
brew install fudgedr-project/tap/fudgectl
```

Manual tap flow (Homebrew 6.0+ requires explicit trust for non-official taps):

```sh
brew tap fudgedr-project/tap
brew trust --formula fudgedr-project/tap/fudgectl
brew install fudgectl
```

## Prerequisites

- `uc` on `PATH` and SSH access to the target hosts.
- Docker on hosts as documented in the
  [fudgedr README](https://github.com/fudgedr-project/fudgedr#readme).
- An S3-compatible bucket with conditional-write support.

The formula installs only the operator CLI `fudgectl`. Hosts receive the pinned
`fudge` and `restic` binaries from `fudgectl init` and `fudgectl sync`; Homebrew
does not install host binaries, Docker, or `uc`.

## Supported platforms

- macOS Intel (`darwin/amd64`) and Apple Silicon (`darwin/arm64`)
- Linux `amd64` and `arm64`

## Upgrade caveat

After upgrading `fudgectl`, run:

```sh
fudgectl --env <env> sync
```

to ship the updated embedded `fudge` and `restic` binaries to hosts. Upgrading
the Homebrew package alone does not update already-provisioned hosts.

## Verification

Release artifacts are published with SHA-256 checksums, a CycloneDX 1.5 SBOM,
and GitHub OIDC build provenance attestations. See the
[fudgedr release runbook](https://github.com/fudgedr-project/fudgedr/blob/main/docs/release.md)
for verification commands, and the
[fudgedr releases](https://github.com/fudgedr-project/fudgedr/releases) for
published assets.

## License

The tap is licensed under Apache-2.0. `fudgectl` is Apache-2.0; embedded restic
is distributed under the BSD 2-Clause License (see `THIRD_PARTY_NOTICES.md` in
each release tarball).
