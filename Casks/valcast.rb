cask "valcast" do
  version "0.4.0"
  sha256 "86a63445da4420eba7cc547f0d6f4f2d41bb4d5057624ba98ad28fe02fa99f38"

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
