class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.12.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.12.0/sbr-macos-arm64.tar.gz"
      sha256 "9fa6f90ddd5e3e6e1cb87ac5246aa45b5948a80e718e2cb61c6041fa75163e08"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.12.0/sbr-linux-arm64.tar.gz"
      sha256 "cbd080b1d576eca0de75b3e5c636569dab32be4beff28f3f0c99154e85eda40a"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.12.0/sbr-linux-x86_64.tar.gz"
      sha256 "a83de4ea8a3a75b105ab72eb0188f3354447b190ac9d8bfc840c5aeb67b84ad4"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
