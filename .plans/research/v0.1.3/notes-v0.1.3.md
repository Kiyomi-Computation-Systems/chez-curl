A documentation and packaging release: the libraries are 0.1.2's, unchanged.

### Added

- **Akku packaging.** An `.akkuignore` keeps the docs site's generator, the
  tests and the vendored submodules out of an Akku install, which takes the
  libraries and `LICENSE` alone. `make check-akku` installs the package as a
  consumer would, and runs a program against the installed libraries.
- **A contributing guide.** [CONTRIBUTING.md](CONTRIBUTING.md) explains how to
  build, test and send a change, and holds the rules the docs are written to.
- **A security policy.** [SECURITY.md](SECURITY.md) explains how to report a
  suspected vulnerability privately, through GitHub, and what is not a
  vulnerability.

### Changed

- **The docs are in plain language.** README.org, every page of `docs/` and
  the examples' comments are reworded for readers who are not native English
  speakers, and for machine translation. No page says anything new.
