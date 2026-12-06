# Changelog

All notable changes to this project will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]


## [1.1.0] - 2026-12-06

### Added

- Expose lightweight `/health`, `/health/ping`, `/health/status`, and `/health/version` endpoints.
- Keep the version endpoint synchronized when preparing semantic releases.

## [1.0.3] - 2026-11-11

### Changed

- Bump the patch release version to `1.0.3`.

## [1.0.2] - 2026-10-31

### Changed

- Bumped the project patch version to `1.0.2`.
- Routed AWS deployment through GitHub’s `production` environment, restricted to the `main` branch.

## [1.0.1] - 2026-10-16

### Changed

- Replaced the GitHub Pages deployment with the existing AWS S3 and CloudFront stack.
- Resolved the deployment bucket and distribution from CloudFormation outputs before publishing `dist/`.
