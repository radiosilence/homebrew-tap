class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.16.5"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.16.5/sift-macos-arm64.tar.gz"
    sha256 "cde446323ddae6fbe058f6f20fef270f74c9061f7807bb959963018a6cb111d4"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.16.5/sift-linux-arm64.tar.gz"
      sha256 "825a3875bac2dfae89e075de2b290ffb3bc82875b89d8a98cc8fdcb520559f4f"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.16.5/sift-linux-x86_64.tar.gz"
      sha256 "b20d8622a56051c70ff39072269aa01894c76f63256a6a957f14a415d9287682"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
