cask "open-wallet" do
  version "2.0.0,4"
  sha256 "550602e8308afbfa45ea783abbada9794e40cdd5b2ef7abc84f7e04c97c469df"

  url "https://github.com/GabrielBrasileiro/open-wallet-macos/releases/download/#{version.csv.first}-#{version.csv.second}/OpenWallet.dmg",
      verified: "github.com/GabrielBrasileiro/open-wallet-macos/"
  name "Open Wallet"
  desc "Brazilian economic data and investment portfolio tracker"
  homepage "https://gabrielbrasileiro.dev/open-wallet-app"

  livecheck do
    url "https://gabrielbrasileiro.github.io/open-wallet-macos/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Open Wallet.app"

  zap trash: [
    "~/Library/Containers/br.com.openwallet",
    "~/Library/Preferences/br.com.openwallet.plist",
  ]
end
