# Open Wallet for Mac

Downloads and update feed. Source code is not in this repository.

Download: https://gabrielbrasileiro.github.io/open-wallet-macos/

The DMGs are in the [releases](https://github.com/GabrielBrasileiro/open-wallet-macos/releases), one per build.

## Homebrew

```bash
brew tap gabrielbrasileiro/open-wallet-macos https://github.com/GabrielBrasileiro/open-wallet-macos
brew trust --cask gabrielbrasileiro/open-wallet-macos/open-wallet
brew install --cask gabrielbrasileiro/open-wallet-macos/open-wallet
```

Homebrew loads casks from a tap outside its own only after `brew trust`, so the second line is needed once. The app updates itself, so `brew upgrade` is not needed. `brew uninstall --cask open-wallet` removes it; add `--zap` to also remove its data.

`Casks/open-wallet.rb` is the cask. The release script updates its version and sha256.

`appcast.xml` is the [Sparkle](https://sparkle-project.org) update feed for the Mac app shipped outside the Mac App Store. The release script generates it, so do not edit it by hand.
