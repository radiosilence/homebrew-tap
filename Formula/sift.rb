class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.18.2"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.18.2/sift-macos-arm64.tar.gz"
    sha256 "693439eb685ae7410ae42ca33d58edd554ba27402e6d3138b85d24ab213d40f6"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.18.2/sift-linux-arm64.tar.gz"
      sha256 "0af362cb471ab3cb1137669df982842e2e87309430fff881d10ee006b2491106"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.18.2/sift-linux-x86_64.tar.gz"
      sha256 "355efa8d63ec540f789af318c7f3859d4cd95e23c3888a79cae87547af8866cc"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
