class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.15.0"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.15.0/sift-macos-arm64.tar.gz"
    sha256 "2f66d194cb0439926f72b4b5c28023aab70cf234326d997ad5218e53d136e09a"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.15.0/sift-linux-arm64.tar.gz"
      sha256 "8922ea4b3a726882fee3d1a161453a6df058e4bad3d6aeffde59a88cb02c67ac"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.15.0/sift-linux-x86_64.tar.gz"
      sha256 "2b1dde4bf308ceb73fdbfc51cf8ec73ea265b34affb5c2ecea64f6b1bae73a8a"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
