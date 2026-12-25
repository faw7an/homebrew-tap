cask "island" do
  version "0.1.9"

  on_arm do
    sha256 "fd1d68b9f5765f61aba8e6a0cda08f239fd93a92a3a188e9a880183da66603b7"

    url "https://github.com/faw7an/homebrew-tap/releases/download/brew-island-0.1.9/Island-macos-arm64.zip"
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
    # Start it right away. Never fails the install, for example over SSH.
    run "/usr/bin/open",
        args:         ["-g", "{{appdir}}/Island.app"],
        must_succeed: false
  end

  uninstall quit: "dev.faw7an.island"

  zap trash: [
    "~/Library/Caches/dev.faw7an.island",
    "~/Library/Preferences/dev.faw7an.island.plist",
  ]

  caveats <<~EOS
    Island starts by itself after installing and upgrading. It has no Dock
    icon or window: play a song and look at the notch. If you do not see it:
      open /Applications/Island.app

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
