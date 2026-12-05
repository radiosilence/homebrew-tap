class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.16.4"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.16.4/sift-macos-arm64.tar.gz"
    sha256 "ef0e1605657c1c9aba3a88ae4f08e04160b76327a8ae10395274429a154bce83"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.16.4/sift-linux-arm64.tar.gz"
      sha256 "e150e97fb7a8c93d740871e907cb6eb5549c93a38eecb604c17381b479004142"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.16.4/sift-linux-x86_64.tar.gz"
      sha256 "6f3c94ef882997d8764313ebdc133d051476db839a1efd951fdf16c231592d8c"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
