cask "valcast@beta" do
  version "0.1.0-beta.1"
  sha256 :no_check

  url "https://github.com/RVP97/valcast/releases/download/v#{version}/Valcast-#{version}.dmg"
  name "Valcast Beta"
  desc "Native SwiftUI and AppKit macOS launcher (beta channel)"
  homepage "https://valcast.vallepinto.com/"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+-beta\.\d+)$/i)
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "Valcast Beta.app"

  uninstall quit: "com.rovapin.valcast.beta"

  zap trash: [
    "~/.config/valcast-beta",
    "~/Library/Application Support/com.rovapin.valcast.beta",
    "~/Library/Caches/com.rovapin.valcast.beta",
    "~/Library/Caches/com.rovapin.valcast.beta.dictation",
    "~/Library/Preferences/com.rovapin.valcast.beta.plist",
  ]
end
