class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.16.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.16.0/sbr-macos-arm64.tar.gz"
      sha256 "f26faf117295e9bdaba5755120ee9e02bb7d9483e29af5349f81d2fde1409313"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.16.0/sbr-linux-arm64.tar.gz"
      sha256 "129297f86ece18242283461a2c2d4446e202eac0f575990d7ac91361e5bfb5fd"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.16.0/sbr-linux-x86_64.tar.gz"
      sha256 "e4730fc3f7b3a6fd2e1b010cb0066cd57f408ba2865a2c66056f7dc021aa7f68"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
