class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.18.0"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.18.0/sift-macos-arm64.tar.gz"
    sha256 "880449eca76cefef66af4a2821b6cb80ecada8c35863129fdef15259a256e423"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.18.0/sift-linux-arm64.tar.gz"
      sha256 "1e5673b0a9155cf72efb0488a0fc229c2b0066f7a16f03669e55db56cdafe4a1"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.18.0/sift-linux-x86_64.tar.gz"
      sha256 "3438881f8c5e7756daa644b90704f8faf2e618541f7d471479c0062716ae35ae"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
