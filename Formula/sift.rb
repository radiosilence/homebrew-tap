class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.18.6"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.18.6/sift-macos-arm64.tar.gz"
    sha256 "2db2b335abf402aead9be23fd6a896960626878e6e52072a4062ed1a4a39cfa4"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.18.6/sift-linux-arm64.tar.gz"
      sha256 "7a3384d77ea10895446618c5ddc7cc710e2a729282f484a72ccc70ff9faf381a"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.18.6/sift-linux-x86_64.tar.gz"
      sha256 "2c6abb1dae98a5e51eab59b47db491e511c689838f5980a845a27a91ba9b5896"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
