class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.18.7"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.18.7/sift-macos-arm64.tar.gz"
    sha256 "6261f49ac10b8463cb14ec736dfa26fb6b13d5f0336867520615f743df4eb840"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.18.7/sift-linux-arm64.tar.gz"
      sha256 "ae36b29914ffb807ac36bdbe87212b7f2b0abff56f81144ec0daa905fe0f9d39"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.18.7/sift-linux-x86_64.tar.gz"
      sha256 "3d808cff3bede75db0cc93790d45ee185065945059b8997c56d73d37d28e27ea"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
