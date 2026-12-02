# Changelog

All notable changes to this project are documented here.
The format follows [Keep a Changelog](https://keepachangelog.com/en/1.1.0/) and the project uses [Semantic Versioning](https://semver.org/).

## [1.0.0] - 2026-12-02

### Added

- Interactive installer (`Installer.bat`) with a trilingual menu (English / Español / Galego):
  - Try the remap now in a temporary, visible session.
  - Install permanently via a shortcut in the Windows Startup folder.
  - Restore Copilot: stop the remap and remove the shortcut.
- Auto-detection of the VS Code executable (user and system-wide installs) plus a `-CodePath` parameter for custom locations.
- Clear error message when VS Code cannot be found, instead of failing silently.
- Per-language READMEs: `README.md` (English), `README.es.md`, `README.gl.md`.
- `CONTRIBUTING.md`, `SECURITY.md`, and this changelog.

### Changed

- `LanzadorCopilot.vbs` now resolves its own folder, so no manual path editing is needed.
- Project files moved to the repository root (previously nested in a duplicate folder).
