# The Homebrew cask for Agneta, kept here and copied into olofd/homebrew-tap by .github/workflows/homebrew.yml
# when a release is published, with the version and each architecture's DMG checksum filled in (docs/RELEASING.md).
cask "agneta" do
  arch arm: "arm64", intel: "x86_64"

  version "0.9.1"
  sha256 arm:   "729fadb3688c2e82dcdf7de827981730bcfdb581aac09c51f1372e081e83ecf0",
         intel: "ea607014d0cf57c018d6aca21df722b190aa526856eb1df8a6dd092e680f2b7c"

  url "https://github.com/olofd/agneta/releases/download/v#{version}/Agneta-#{version}-#{arch}.dmg"
  name "Agneta"
  desc "Give Mac apps an AI agent you control"
  homepage "https://agneta.dahlbom.io"

  livecheck do
    url :url
    strategy :github_latest
  end

  # Agneta updates itself (Sparkle); brew leaves that to it.
  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Agneta.app"

  # What Reset Agneta removes, less its Keychain items, which only the app can find.
  zap trash: [
    "~/Library/Application Support/com.objectivecoder.agneta",
    "~/Library/Application Support/com.objectivecoder.agneta Workspaces",
    "~/Library/Caches/com.objectivecoder.agneta",
    "~/Library/HTTPStorages/com.objectivecoder.agneta",
    "~/Library/Logs/Agneta",
    "~/Library/Preferences/com.objectivecoder.agneta.plist",
  ]

  caveats <<~EOS
    Open Agneta from Applications. It lives in the menu bar (the linked rings beside the clock), not in the Dock.
  EOS
end
