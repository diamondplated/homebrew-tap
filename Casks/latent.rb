cask "latent" do
  version "0.3.0"
  sha256 "e0fe2297d79f4a36b3fa2c8acff47a916bfc6842d557f26c639e74542e3baaf4"

  url "https://github.com/diamondplated/mac-apps/releases/download/latent-v#{version}/Latent-#{version}.zip",
      verified: "github.com/diamondplated/mac-apps/"
  # mac-apps holds several apps, so its "latest" release may be another app's.
  # Take the newest published release tagged latent-v<version>.
  livecheck do
    url :url
    regex(/^latent-v(\d+(?:\.\d+)+)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"] || release["prerelease"]

        match = release["tag_name"]&.match(regex)
        next if match.blank?

        match[1]
      end
    end
  end

  name "Latent"
  desc "Folder-first photo viewer with a local AI enhancement pipeline"
  homepage "https://github.com/diamondplated/mac-apps/tree/main/Latent"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "Latent.app"

  uninstall quit: "com.diamondplated.latent"

  zap trash: [
    "~/Library/Preferences/com.diamondplated.latent.plist",
    "~/Library/Saved Application State/com.diamondplated.latent.savedState",
    "~/Library/Application Support/Latent",
  ]

  caveats <<~EOS
    Latent is ad-hoc signed, not notarized — this project has no Apple
    Developer ID — and Homebrew 6 always applies macOS's quarantine attribute
    with no opt-out. So macOS WILL block the first launch.

    Approve it once, either way:

      • Open it, then go to System Settings → Privacy & Security and click
        "Open Anyway", or
      • Remove the attribute yourself, if you trust this build:
          xattr -dr com.apple.quarantine /Applications/Latent.app

    That second one disables a macOS security check for this app. It is your
    call to make deliberately, which is why it is not done for you here.

    The AI enhancement stages need model weights that are NOT bundled. Without
    them Latent still works: Sharpen runs classically, Upscale falls back to
    Lanczos, and the rest pass through. To enable them, clone diamondplated/mac-apps and run
    Latent/scripts/setup_models.sh (~1.2 GB, one time).

    Read THIRD_PARTY_MODELS.md before shipping anything commercial built on the
    face-restore stage — GFPGAN's license has non-commercial carve-outs.
  EOS
end
