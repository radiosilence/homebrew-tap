class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.16.7"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.16.7/sift-macos-arm64.tar.gz"
    sha256 "8b55f8c05589379f228ac1f6dba9727f38bdce0808e81335765cd418bb7b2edd"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.16.7/sift-linux-arm64.tar.gz"
      sha256 "b45968cd71b1da5a8ae45b6e5ae8f0da337d01e476e6114e4237df61d819e140"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.16.7/sift-linux-x86_64.tar.gz"
      sha256 "02287fd308b2f6136159db80c426b41d8ff870f8dd8b0fa4c950ee561042cc23"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
