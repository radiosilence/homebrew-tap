class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.16.6"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.16.6/sift-macos-arm64.tar.gz"
    sha256 "ce1cd5a82ad7142c24c1f87ccc8c7cc04f1adffb08ebaada42ac18c4cc47f9a8"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.16.6/sift-linux-arm64.tar.gz"
      sha256 "1051d7dbfd6e67fc1e3621c130cfdd4e2ad69257a8cf679619ca07f11b10b502"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.16.6/sift-linux-x86_64.tar.gz"
      sha256 "22b08aabd7b0263db44b7e68d2127bd9af9e3c6a8d24d6dbdd0a54982304503a"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
