# purelind/homebrew-tap

The official Homebrew tap for [Pulsar](https://pulsarmac.app/), a native system monitor for macOS.

The cask downloads the same archive that is offered on [pulsarmac.app](https://pulsarmac.app/). It is signed with a Developer ID and notarized by Apple, and Homebrew checks its SHA-256 before installing. Pulsar requires macOS 14 (Sonoma) or later on Apple silicon.

The cask is named `pulsar-monitor` because `pulsar` in Homebrew's main cask repository is a different app.

## Install

```bash
brew install --cask purelind/tap/pulsar-monitor
```

## Upgrade

Pulsar updates itself from its menu, so Homebrew skips it in a plain `brew upgrade`. To upgrade through Homebrew instead:

```bash
brew upgrade --cask --greedy pulsar-monitor
```

## Uninstall

```bash
brew uninstall --cask pulsar-monitor
```

To also remove Pulsar's settings and local records (incident log, history, trial and license files):

```bash
brew uninstall --cask --zap pulsar-monitor
```

## Support

Questions and bug reports: see the contact details on [pulsarmac.app](https://pulsarmac.app/).
