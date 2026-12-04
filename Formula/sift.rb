class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.16.2"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.16.2/sift-macos-arm64.tar.gz"
    sha256 "4df9e27f60467c6141373261a15963d9fc15fac8ba2b940c566995893b267fcb"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.16.2/sift-linux-arm64.tar.gz"
      sha256 "b468442ce6a7b8731191d25b075cc3b84896a0fe80aadf883fb1f37bd4af7b34"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.16.2/sift-linux-x86_64.tar.gz"
      sha256 "b62674e36a4d7e330934a8f831071a60d0b4230720d8e59358f50fb29d1ee1fa"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
