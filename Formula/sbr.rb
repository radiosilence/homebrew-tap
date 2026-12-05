class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.7.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.7.2/sbr-macos-arm64.tar.gz"
      sha256 "81c0a434299f30f741d1b947b299de42eb614e4bfe553e8de3ebe00f533076d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.7.2/sbr-linux-arm64.tar.gz"
      sha256 "9af7aa6dffe0cba0f678b2e4463ba78715f3fa1d85b7e3676507a5383e9814da"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.7.2/sbr-linux-x86_64.tar.gz"
      sha256 "b4e794b8deeee7b9572e1ee0450592af209bbc5d1cb6de2504891667480a466c"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
