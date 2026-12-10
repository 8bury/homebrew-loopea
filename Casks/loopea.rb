cask "loopea" do
  arch arm: "arm64", intel: "x64"

  version "0.4.1"
  sha256 arm:   "06945c00641a1854f5e407e8b876aab7c24f6c024a90506063b12ab726b87020",
         intel: "f89a2f71d53925789cf5c0e84794aa721921f40dca928497fcffdecf5f3c725f"

  url "https://downloads.useloopea.com/desktop/Loopea-#{version}-#{arch}.dmg"
  name "Loopea"
  desc "Browse, preview, download and upload audio samples and packs"
  homepage "https://useloopea.com/"

  livecheck do
    url "https://downloads.useloopea.com/desktop/latest-mac.yml"
    strategy :electron_builder
  end

  auto_updates true
  depends_on macos: :ventura

  app "loopea.app"

  zap trash: [
    "~/Library/Application Support/Loopea",
    "~/Library/Caches/Loopea",
    "~/Library/Caches/app.loopea.desktop",
    "~/Library/Caches/@loopeadesktop-updater",
    "~/Library/HTTPStorages/app.loopea.desktop",
    "~/Library/Logs/Loopea",
    "~/Library/Preferences/app.loopea.desktop.plist",
    "~/Library/Saved Application State/app.loopea.desktop.savedState",
    "~/Library/WebKit/app.loopea.desktop",
  ]

  caveats <<~EOS
    Loopea is signed ad hoc and not notarized by Apple yet, so Gatekeeper may
    block the first launch. If the download was quarantined, reinstall with:
      brew install --cask --no-quarantine loopea
    or allow Loopea in System Settings > Privacy & Security.
  EOS
end
