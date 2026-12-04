class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.16.1"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.16.1/sift-macos-arm64.tar.gz"
    sha256 "2df1b2d3b8f1eae40a070391e1ed281ac365549c46fa96882acc8b6271933a29"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.16.1/sift-linux-arm64.tar.gz"
      sha256 "8207830cb53d4deb4d88f945ce3c52d2234470b32a92ac771115fbbbf017c3af"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.16.1/sift-linux-x86_64.tar.gz"
      sha256 "1447868e96d5b772a0bc3a427463a5fd4db0ec1536b7a0f1046ca6fd4be487e0"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
