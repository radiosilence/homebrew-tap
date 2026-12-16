class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.15.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.15.0/sbr-macos-arm64.tar.gz"
      sha256 "4882f920a8ee1af5389d19af5e782a0e5e0655f6e504fcbd32a4badb9788c9b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.15.0/sbr-linux-arm64.tar.gz"
      sha256 "db04edb466140f6ef771e029dc82beed6b2015eee2c508864fa94634db74ed5e"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.15.0/sbr-linux-x86_64.tar.gz"
      sha256 "a244848cb1a4d85f3488f09dc0541c8ef51411501f55ac8394f02e2bee27ed69"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
