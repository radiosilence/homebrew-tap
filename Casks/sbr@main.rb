cask "sbr@main" do
  version "0.16.1-main.654"
  sha256 "988d60e4cc02f6fa89f565d5eed04bfe9d07e0f67179011561031f7941658fdc"

  url "https://github.com/radiosilence/sbr/releases/download/main-build/sbr-#{version}.dmg"
  name "sbr"
  desc "Proxy client compatible with sing-box configurations, built from main"
  homepage "https://sbr.blit.cc"

  conflicts_with cask: "sbr"
  depends_on macos: :tahoe

  app "sbr.app"

  zap trash: [
    "~/Library/Containers/cc.blit.sbr.mac",
    "~/Library/Group Containers/2256Q92VF2.cc.blit.sbr",
  ]
end
