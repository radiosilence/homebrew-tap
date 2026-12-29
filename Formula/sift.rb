class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.18.5"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.18.5/sift-macos-arm64.tar.gz"
    sha256 "86cfcb0f69275c0b3bfb403796009bb0325d2a8a44b1fdda1167057c27fe09c7"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.18.5/sift-linux-arm64.tar.gz"
      sha256 "8c09c80ed5788934349c024b3b8d133874be55d6c39ae7cd3b4a30dc1b047ac5"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.18.5/sift-linux-x86_64.tar.gz"
      sha256 "896cba0b4709a667a69213bf473be4714375aedb00428ac622540cdd9c8395bb"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
