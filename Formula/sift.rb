class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.18.4"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.18.4/sift-macos-arm64.tar.gz"
    sha256 "bbe9da6ec3b234f6587784fb56ab10f7f33093466de3d80bd7b7e976ee4ce832"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.18.4/sift-linux-arm64.tar.gz"
      sha256 "b1519a2641805078257b0c9760e273e0c1b72deed03bf3da77bc85792fd30ab5"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.18.4/sift-linux-x86_64.tar.gz"
      sha256 "d3c92e05ce3aaa40669ae259f2ec836c11aa88d61bd75c285575b08ed18475d4"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
