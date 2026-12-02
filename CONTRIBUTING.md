# Contributing

Thanks for your interest in this project. It is intentionally small, so contributions should stay focused.

## How to help

- **Bug reports**: open an issue with your Windows version, how you installed (installer option 1, 2 or manual), and the exact error message or behavior.
- **Pull requests**: keep changes minimal. The project is two scripts and an installer — new features should justify themselves.

## Before opening a pull request

1. Test on a real Windows 10/11 machine (the keyboard hook cannot be tested in CI).
2. Keep `Installer.bat` free of non-ASCII characters and `chcp` tricks — it must render correctly on every codepage.
3. If you change user-facing text, update all three READMEs (`README.md`, `README.es.md`, `README.gl.md`).
4. Document user-visible changes in `CHANGELOG.md`.

## Code style

- PowerShell: comment-based help at the top, single purpose per script, no external dependencies beyond the .NET Framework shipped with Windows.
- Batch: ASCII only, `setlocal` at the top, no admin rights required.
