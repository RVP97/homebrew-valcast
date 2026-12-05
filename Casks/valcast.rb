cask "valcast" do
  version "0.10.6"
  sha256 "b426f08302682c917dac8826f323f8b83ff7292c4530a3bac425150de31be866"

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
