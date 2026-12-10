class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.12.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.12.2/sbr-macos-arm64.tar.gz"
      sha256 "8c2b2a2340c6657789aa9526063122e39b1dca30b1ca067a19525ff331d69979"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.12.2/sbr-linux-arm64.tar.gz"
      sha256 "7f92bdfbe7e261cc7e6b071576f92daaed46edaa3d3858de5fbbd819101b20ca"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.12.2/sbr-linux-x86_64.tar.gz"
      sha256 "e4dbfe868819425ea43c2f63a3b1dd26a9cdc036d994c0bc3a0007bfd374055b"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
