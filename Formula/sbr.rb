class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.12.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.12.1/sbr-macos-arm64.tar.gz"
      sha256 "3b84c775a9c2ea42a9840135b57f0b68054903ee371c255751dc4077cd62b9cb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.12.1/sbr-linux-arm64.tar.gz"
      sha256 "85aace06cb98726cda942b29ca52a8e72e9437b9a8bd07c24cbaa2647d898e50"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.12.1/sbr-linux-x86_64.tar.gz"
      sha256 "a18432134030ebf67e1f9c6e59f58063050840bc6e32b441c56dee1a8b035255"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
