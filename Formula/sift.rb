class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.17.1"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.17.1/sift-macos-arm64.tar.gz"
    sha256 "640c76e6497c2383cd21ff87bd5cec3e526e0db0cc9958ee5dbc9971a8c417ab"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.17.1/sift-linux-arm64.tar.gz"
      sha256 "151828cfa320e926bbb57e4ea5c12fb335305980f168f57dd813db75827e8404"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.17.1/sift-linux-x86_64.tar.gz"
      sha256 "e5d60c8866014830e48c63f4e0592320a3fefbc61380c62ecbec27229257c839"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
