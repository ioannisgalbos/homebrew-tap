# homebrew-tap

Homebrew tap for [tidy-ep](https://github.com/ioannisgalbos/tidy-ep), a music collection organiser for macOS.

## Install

```sh
brew install --cask ioannisgalbos/tap/tidy-ep
```

On newer Homebrew versions that require trusting third-party taps first, run:

```sh
brew trust ioannisgalbos/tap
brew install --cask ioannisgalbos/tap/tidy-ep
```

## Upgrade

```sh
brew upgrade --cask tidy-ep
```

## Uninstall

```sh
brew uninstall --cask tidy-ep
```

To also remove tidy-ep's settings (`~/.config/tidy-ep`):

```sh
brew uninstall --cask --zap tidy-ep
```

## First launch and Gatekeeper

The tidy-ep `.dmg` is ad-hoc signed but not Apple-notarized. Current Homebrew
always marks cask downloads as quarantined (the old `--no-quarantine` flag has
been removed), so macOS Gatekeeper may block the first launch, just as it does
for a browser download.

If that happens, clear the quarantine flag once:

```sh
xattr -cr /Applications/tidy-ep.app
```

or allow tidy-ep in **System Settings → Privacy & Security**.

## Project

Source, releases and the `install.sh` installer: <https://github.com/ioannisgalbos/tidy-ep>
