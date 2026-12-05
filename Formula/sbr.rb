class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.7.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.7.3/sbr-macos-arm64.tar.gz"
      sha256 "36f9e4e71daee2d4fb0c2e5071e36dc12baf2d684640e40b6218e7a5eb528ef0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.7.3/sbr-linux-arm64.tar.gz"
      sha256 "4a8a3d689d3602ccb8dff3edecb08d74c90c7c8a16abd5827f33f2a6df3942e1"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.7.3/sbr-linux-x86_64.tar.gz"
      sha256 "e41619557cf7ed2a63483ae865884051903942f485767784a6b5010e063e95ae"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
