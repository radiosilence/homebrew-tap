cask "dither@main" do
  version :latest
  sha256 :no_check

  url "https://github.com/radiosilence/dither/releases/download/main-build/Dither.dmg"
  name "dither"
  desc "Client for a self-hosted image and video host, built from main"
  homepage "https://github.com/radiosilence/dither"

  auto_updates true
  conflicts_with cask: "dither"
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "dither.app"

  uninstall quit: "cc.blit.dither"

  zap trash: [
    "~/Library/Application Support/dither",
    "~/Library/Caches/dither",
    "~/Library/Preferences/cc.blit.dither.plist",
  ]
end
