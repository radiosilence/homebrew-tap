class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.17.0"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.17.0/sift-macos-arm64.tar.gz"
    sha256 "1c6b432f262a7dfd54873d0eedf7e9fec37794c62441209340984d0e413ceb60"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.17.0/sift-linux-arm64.tar.gz"
      sha256 "8c8f196d2f8ada8f8671de7ed7862e2028deb05b84f37fb961035903870f0be3"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.17.0/sift-linux-x86_64.tar.gz"
      sha256 "cec81dbef092d9945ee73ee39df21c89eb80867046ce869603b659404c6ac6be"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
