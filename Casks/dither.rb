cask "dither" do
  version "0.25.0"
  sha256 "f3df0c6a09ebba10262e3a0450c010c4cacdb3484aaba7b2caae7123bf6da107"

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
