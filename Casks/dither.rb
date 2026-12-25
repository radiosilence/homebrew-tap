cask "dither" do
  version "0.29.1"
  sha256 "7999ff510fa61a4b694cdc91c6f9c4b13a33e0e4f1fd37b2d5be838a6c4a5020"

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
