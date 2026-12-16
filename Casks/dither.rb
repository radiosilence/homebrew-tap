cask "dither" do
  version "0.21.0"
  sha256 "0b6b19f3295e48174b08828d45d13102d363584ebb1fff4daa8ff787cd4098cf"

  url "https://github.com/radiosilence/dither/releases/download/v#{version}/Dither.dmg"
  name "dither"
  desc "Client for a self-hosted image and video host"
  homepage "https://github.com/radiosilence/dither"

  auto_updates true
  conflicts_with cask: "dither@main"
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
