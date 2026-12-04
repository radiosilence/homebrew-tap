class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.16.0"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.16.0/sift-macos-arm64.tar.gz"
    sha256 "022450b420168fd9fcf759cb2894628aadc20f5749ffd615b7f1d16285171e09"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.16.0/sift-linux-arm64.tar.gz"
      sha256 "9ec96e6dabd0e786eeac41403dd0df86b02c3d8ad75f67f008555e296d621a82"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.16.0/sift-linux-x86_64.tar.gz"
      sha256 "9d9bbb3c8609a115519d008ff72b4310bb592859f46b73cc798937cbd4959c1f"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
