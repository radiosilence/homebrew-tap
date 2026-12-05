class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.16.3"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.16.3/sift-macos-arm64.tar.gz"
    sha256 "3ced690ec51306fe577b1809268791f9faa9fa4bcbb592557ed00807b516514b"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.16.3/sift-linux-arm64.tar.gz"
      sha256 "5acfc1ce38e84c4f646e5770b168f3d3627a3fad253f15f4398d9c609fb46c8f"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.16.3/sift-linux-x86_64.tar.gz"
      sha256 "3e48effd24a6878dded40a0a2b3b8f953ae7b4d01f17dd28953aaf7a6e3629ee"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
