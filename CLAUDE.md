# realm-swift-xcframeworks

Pre-built static XCFrameworks for realm-swift, published as GitHub Releases. [README.md](README.md) is the source of truth for usage, tracked branches, the release pipeline, artifact names and versioning. Read it first.

## Why this repository exists

realm/realm-swift does publish XCFrameworks in its own releases, but they lag months behind and track only `master`. This repository tracks the `community` branch as well, which is the branch WorkoutLogger depends on. Building RealmSwift from source through SPM costs more than 5 minutes on a clean build; consuming a pre-built binary target costs seconds.

## Build environment

GitHub Actions builds run on the **Mac Mini self-hosted runner** (euler), not on GitHub-hosted runners. Builds trigger on a daily cron job and on manual dispatch.

## Consumer

WorkoutLogger consumes these releases through an SPM binary target. Changing an artifact name, a release tag format or a checksum breaks that build, so update the consumer in the same change.
