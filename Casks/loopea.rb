cask "loopea" do
  arch arm: "arm64", intel: "x64"

  version "0.4.2"
  sha256 arm:   "5ef1dde285b6714762f85ce3c77e0faae727fd98656df31179508fd289a73c55",
         intel: "2475e1696df16c067c5b0cfc7b0a0ca106ade7e4d2316e8d7399cf88d08761b7"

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
