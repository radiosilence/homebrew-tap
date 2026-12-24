class Sift < Formula
  desc "Match music against MusicBrainz, tag it, and file it into a library"
  homepage "https://github.com/radiosilence/sift"
  version "0.18.1"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/sift/releases/download/v0.18.1/sift-macos-arm64.tar.gz"
    sha256 "8c1e77ddbf1d0316dcaab3f5fc2598a6b368121ecea6e3ebfbbc909890a6350d"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sift/releases/download/v0.18.1/sift-linux-arm64.tar.gz"
      sha256 "4b0ecdc1c088155215e99c04adc64d03aaf6b42ed50ce1efe15970e9e25539c0"
    end
    on_intel do
      url "https://github.com/radiosilence/sift/releases/download/v0.18.1/sift-linux-x86_64.tar.gz"
      sha256 "1378837a72e1f585a3b75a7a2a0e68036cde6ee94defb85adaec271a80cdac6f"
    end
  end
  def install
    bin.install "sift"
  end
  test do
    assert_match "sift", shell_output("#{bin}/sift --version")
  end
end
