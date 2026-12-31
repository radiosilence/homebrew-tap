cask "dither" do
  version "0.35.1"
  sha256 "b083c714410a57b85aeb870168774aecf347ab1d4aaa9a1ed28b49afd5f943e9"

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
