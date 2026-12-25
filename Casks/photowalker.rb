cask "photowalker" do
  version "0.2.1"
  sha256 "487799dfea84c14d6bf602d8765a39973617c69887265fd13815082a78a154da"

  url "https://github.com/radiosilence/photowalker/releases/download/v#{version}/Photowalker.dmg"
  name "photowalker"
  desc "Geotags photos from walks on Strava or in GPX, TCX and FIT files"
  homepage "https://github.com/radiosilence/photowalker"

  # The app replaces itself with each release, so `brew upgrade` leaves it
  # alone unless asked with --greedy.
  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "photowalker.app"

  uninstall quit: "cc.blit.photowalker"

  # What is the app's alone: the sign-in to Strava beside it in
  # ~/.config/photowalker is shared with the command and the plug-in, and stays.
  zap trash: [
    "~/.cache/photowalker-app",
    "~/.config/photowalker/app.json",
    "~/.config/photowalker/last-version",
    "~/.config/photowalker/update-failure",
    "~/Library/Preferences/cc.blit.photowalker.plist",
  ]
end
