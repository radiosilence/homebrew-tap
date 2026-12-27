class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.18.3"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.18.3/sift-macos-arm64.tar.gz"
    sha256 "9498c92e2da911f43da67741548806b2e4d804d01ca8733ef910ab84d67e7009"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.18.3/sift-linux-arm64.tar.gz"
      sha256 "b772b811cdb10a861c0652cc79acd12b4ba348dff91b5cf9b3852ae71e021226"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.18.3/sift-linux-x86_64.tar.gz"
      sha256 "b5719d108c81650e769054b7b5ab98b78a1090e39ca12a777e0f505b2bb7021f"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
