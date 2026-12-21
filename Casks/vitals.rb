cask "vitals" do
  version "1.0.14"

  on_arm do
    sha256 "1eda6af02ab968ff091e8ae4b6cb9156904f9f7310851932c9d39393252f2718"

    url "https://github.com/faw7an/homebrew-tap/releases/download/brew-vitals-1.0.14/Vitals-macos-arm64.zip"
  end

  name "Vitals"
  desc "Dock panel showing battery temperature, CPU, memory and storage history"
  homepage "https://github.com/faw7an/vitals"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Vitals.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vitals.app"],
        sudo: false
  end

  uninstall quit: "com.faw7an.vitals"

  zap trash: [
    "~/Library/Application Support/Vitals",
    "~/Library/Preferences/com.faw7an.vitals.plist",
  ]

  caveats <<~EOS
    Vitals is not notarized. This cask recursively removes the
    com.apple.quarantine attribute from Vitals.app after installation and
    upgrades. This affects Vitals.app only and allows macOS to open this
    downloaded app without the "cannot verify" warning. Install only if you
    trust this source.

    To build Vitals from source instead:
      git clone https://github.com/faw7an/vitals.git
      cd vitals
      ./scripts/install.sh
  EOS
end
