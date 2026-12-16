cask "koan-app@main" do
  version :latest
  sha256 :no_check

  url "https://github.com/radiosilence/koan/releases/download/main-build/Koan.dmg"
  name "koan"
  desc "Bit-perfect music player, built from main"
  homepage "https://github.com/radiosilence/koan"

  # The app replaces itself with each build from main.
  auto_updates true
  conflicts_with cask: "koan-app"
  depends_on macos: :tahoe

  app "kōan.app"

  uninstall quit: "cc.blit.koan.desktop"

  zap trash: [
    "~/Library/Application Support/koan",
    "~/Library/Caches/koan",
    "~/Library/Preferences/cc.blit.koan.desktop.plist",
  ]
end
