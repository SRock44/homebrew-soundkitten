# homebrew-soundkitten

Homebrew Cask for [SoundKitten](https://github.com/SRock44/soundkitten), an unofficial, open-source, streaming-only client for SoundCloud.

## Install

```sh
brew tap SRock44/soundkitten
brew install --cask soundkitten
```

## Why this exists

SoundKitten's macOS builds aren't code-signed/notarized by Apple yet (that requires a paid Apple Developer Program membership), so a direct `.dmg` download gets flagged by Gatekeeper as "damaged." Installing through Homebrew avoids that: `brew install --cask` clears the quarantine flag as part of a normal install, no extra steps needed.

## Updating

```sh
brew update
brew upgrade --cask soundkitten
```
