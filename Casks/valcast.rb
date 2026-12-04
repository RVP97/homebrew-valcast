cask "valcast" do
  version "0.8.0"
  sha256 "6276d27bb16d751ce1b97c9af28521739d24a5e0855510eba86dad51634b4d5b"

  url "https://github.com/RVP97/valcast/releases/download/v#{version}/Valcast-#{version}.dmg"
  name "Valcast"
  desc "Native SwiftUI and AppKit macOS launcher with File Search, Quick Look, and iCloud Sync"
  homepage "https://valcast.vallepinto.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+)$/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Valcast.app"

  uninstall quit: "com.rovapin.valcast"

  zap trash: [
    "~/.config/valcast",
    "~/Library/Application Support/com.rovapin.valcast",
    "~/Library/Caches/ClipboardTextHelper",
    "~/Library/Caches/com.rovapin.valcast",
    "~/Library/Caches/com.rovapin.valcast.dictation",
    "~/Library/Preferences/com.rovapin.valcast.plist",
  ]
end
