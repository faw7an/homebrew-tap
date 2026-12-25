cask "island" do
  version "0.1.11"

  on_arm do
    sha256 "dd984682a40dcf9d3674fde65b53a13dead2650fd65ad60c4608f386b92c0c78"

    url "https://github.com/faw7an/homebrew-tap/releases/download/brew-island-0.1.11/Island-macos-arm64.zip"
  end

  name "Island"
  desc "Dynamic Island music player for the notch"
  homepage "https://github.com/faw7an/island"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Island.app"

  # Deliberately bypasses Gatekeeper for Island.app only: it is not notarized.
  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Island.app"],
        sudo: false
  end

  uninstall quit: "dev.faw7an.island"

  zap trash: [
    "~/Library/Caches/dev.faw7an.island",
    "~/Library/Preferences/dev.faw7an.island.plist",
  ]

  caveats <<~EOS
    Homebrew does not let casks start apps. After installing or upgrading, run:
      open /Applications/Island.app
    It has no Dock icon or window: play a song and look at the notch.

    THIS CASK BYPASSES GATEKEEPER for Island.app.

    Island is not notarized by Apple (no paid Apple Developer account), so
    this cask removes the com.apple.quarantine attribute from Island.app after
    every install and upgrade. macOS then skips its first-launch safety check
    for this app. Other apps and your Gatekeeper settings are not changed.
    Install only if you trust this source.

    To build Island from source instead:
      git clone https://github.com/faw7an/island.git
      cd island
      ./scripts/bundle.sh
  EOS
end
