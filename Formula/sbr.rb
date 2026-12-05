class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.8.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.8.0/sbr-macos-arm64.tar.gz"
      sha256 "540c4ce80aecce221e3f6264121aee74767debc59a525febdf384a73097438e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.8.0/sbr-linux-arm64.tar.gz"
      sha256 "4d84e6a12997dca3945179010da6c29f488f1f0babe04cacb19d7335c836ce39"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.8.0/sbr-linux-x86_64.tar.gz"
      sha256 "b8ad37e2b71ac193a7a60fc7053d3a19619fde35e576502336f437644a166d7e"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
