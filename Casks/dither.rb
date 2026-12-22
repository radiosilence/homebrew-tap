cask "dither" do
  version "0.26.0"
  sha256 "3251cb12973805f80efa08cf7b417e86cddb3b20abf36ed5eb600ef95ae0beec"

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
