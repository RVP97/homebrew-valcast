cask "valcast" do
  version "0.9.1"
  sha256 "341444500dc89a021c3b1a5c1e4b0586d61dd52cb36c4dc585a8202a52aaf486"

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
