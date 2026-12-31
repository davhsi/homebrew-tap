cask "crab" do
  version "0.1.0"
  sha256 "bf55250d002e333c472647c20e1f8b0753a9a63554deba96d0f4be6eac027cb0"

  url "https://github.com/davhsi/crab/releases/download/v#{version}/Crab-#{version}-macOS-arm64.zip",
      verified: "github.com/davhsi/crab/"
  name "Crab"
  desc "Local, privacy-first push-to-talk dictation powered by TinyASR"
  homepage "https://github.com/davhsi/crab"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Crab.app"

  postflight_steps do
    # Release builds are ad-hoc signed (no Apple Developer ID / notarization) and Homebrew
    # quarantines cask downloads, which makes Gatekeeper refuse an ad-hoc app. Clear the
    # quarantine flag so the app opens normally; remove once releases are notarized.
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Crab.app"],
        writable_paths: ["{{appdir}}/Crab.app"]
  end

  zap trash: [
    "~/Library/Application Support/Crab",
    "~/Library/Preferences/app.crab.dictation.plist",
  ]
end
