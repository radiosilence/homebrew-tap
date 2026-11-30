class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.14.1"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.14.1/sift-macos-arm64.tar.gz"
    sha256 "507c2a43b43ed8b6870ce8d99d006451f4fbcccb89d8fe1f6e21f8e272bf6e48"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.14.1/sift-linux-arm64.tar.gz"
      sha256 "6429ae572bc17640ee58dd14061e236896a20e64374097a4d3e191c486518f65"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.14.1/sift-linux-x86_64.tar.gz"
      sha256 "b4a14fc64f8e63315013133c7c78b9cc9a4f9ee3428511786016ca2cb378cc75"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
