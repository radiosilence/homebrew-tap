class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.7.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.7.0/sbr-macos-arm64.tar.gz"
      sha256 "4e5974de106602c6a1abd58b9f24636f3b0ccfcf8329c8983a8ca1f0c0cf1d3a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.7.0/sbr-linux-arm64.tar.gz"
      sha256 "47d610ad645e4efd402d7e8afbe6e0361a2ef2819b76602bd54d57c0af9a566f"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.7.0/sbr-linux-x86_64.tar.gz"
      sha256 "b9b1981f367c18138046aaa4f0b5a17207b085191f95c0ca42e18a3d6abc4081"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
