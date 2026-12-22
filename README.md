# Open Wallet for macOS

Downloads and update feed for the Open Wallet Mac app shipped outside the Mac App Store.

## Download

Get the latest `OpenWallet-<version>.dmg` from [Releases](https://github.com/GabrielBrasileiro/open-wallet-macos/releases/latest), open it and drag Open Wallet to Applications.

Requires macOS 14 or later. The app is signed with Developer ID and notarized by Apple, and updates itself from this repository.

## Update feed

The app checks [`appcast.xml`](https://gabrielbrasileiro.github.io/open-wallet-macos/appcast.xml) with [Sparkle](https://sparkle-project.org). Each release adds an item to it, signed with the project's EdDSA key, pointing to the DMG of that release. Do not edit it by hand: the release script generates it.
