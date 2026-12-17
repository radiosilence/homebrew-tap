cask "dither" do
  version "0.22.0"
  sha256 "f2f04439c12f4ba9e4fcdb13e66fb3723310b841eb8f8f44a90ab1926b9b6e72"

  url "https://github.com/radiosilence/dither/releases/download/v#{version}/Dither.dmg"
  name "dither"
  desc "Client for a self-hosted image and video host"
  homepage "https://github.com/radiosilence/dither"

  auto_updates true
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
