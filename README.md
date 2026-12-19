# Datum Homebrew tap

Homebrew packages for [Datum](https://datumos.ai).

## Datum Desktop (macOS, Apple Silicon)

```sh
brew install datumos-ai/tap/datum-desktop
```

Installs `/Applications/Datum.app` and the `datum-desktop` command. Datum Desktop is signed with a
Developer ID and notarized by Apple, and it updates itself, so `brew upgrade` leaves it alone.

```sh
brew uninstall --cask datum-desktop          # remove the app
brew uninstall --zap --cask datum-desktop    # and its settings (~/.config/datum-desktop)
```

## How this tap is updated

`Casks/datum-desktop.rb` is written by Datum Desktop's release: every release pushes the cask with
its version and checksum. Its source lives in the app's repository
(`distribution/homebrew/datum-desktop.rb`); changes made here are overwritten by the next release.

Every change of a cask is tested on a macOS runner (`.github/workflows/test.yml`): `brew audit`,
install, Gatekeeper's verdict on the installed app, the command, uninstall.
