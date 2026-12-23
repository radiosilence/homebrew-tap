cask "dither" do
  version "0.28.0"
  sha256 "c9479af39be7113dacc22b5004922deb217a61990c12854227198bd079d25f65"

  url "https://github.com/radiosilence/dither/releases/download/v#{version}/Dither.dmg"
  name "dïther"
  desc "Client for a self-hosted image and video host"
  homepage "https://github.com/radiosilence/dither"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "dïther.app"

  uninstall quit: "cc.blit.dither"

  zap trash: [
    "~/Library/Application Support/dither",
    "~/Library/Caches/dither",
    "~/Library/Preferences/cc.blit.dither.plist",
  ]
end
