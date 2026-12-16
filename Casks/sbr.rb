cask "sbr" do
  version "0.16.0"
  sha256 "7688b06ecae1cd287ff0a6001141b054a5aa00b067869ffb21f92f50cb8bc2e5"

  url "https://github.com/radiosilence/sbr/releases/download/v#{version}/sbr-#{version}.dmg"
  name "sbr"
  desc "Proxy client compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"

  conflicts_with cask: "sbr@main"
  depends_on macos: :tahoe

  app "sbr.app"

  zap trash: [
    "~/Library/Containers/cc.blit.sbr.mac",
    "~/Library/Group Containers/2256Q92VF2.cc.blit.sbr",
  ]
end
