cask "mac-tools" do
  version "1.7.0"
  sha256 "859b79c8be6b183855e0d9d344809cbf15bc0023d8649cbef1f5ca02687d1213"

  url "https://github.com/diamondplated/mac-tools-releases/releases/download/v#{version}/Mac-Tools-#{version}.zip",
      verified: "github.com/diamondplated/mac-tools-releases/"
  livecheck do
    url :url
    strategy :github_latest
  end

  name "Mac Tools"
  desc "Installs, updates and configures DockPeek, ScreenWren, Sift and six more apps"
  homepage "https://github.com/diamondplated/mac-tools-releases"

  # Sparkle updates the app in place, so brew upgrade leaves it alone.
  auto_updates true
  depends_on macos: :sonoma

  app "Mac Tools.app"

  uninstall quit: "com.andrew.mactools"

  zap trash: [
    "~/Library/Application Support/Mac Tools",
    "~/Library/Caches/com.andrew.mactools",
    "~/Library/HTTPStorages/com.andrew.mactools",
    "~/Library/Preferences/com.andrew.mactools.plist",
    "~/Library/Saved Application State/com.andrew.mactools.savedState",
  ]

  caveats <<~EOS
    Mac Tools is signed with an Apple Developer ID and notarized, so it opens
    without a trip to System Settings.

    It installs DockPeek, ScreenWren, ScrollSplit, LinkRoutes, StayLit, MixBar,
    RightHere, Latent and Sift from inside the app; each asks for its own
    permissions on first launch. ScreenWren needs macOS 26 or later.
  EOS
end
