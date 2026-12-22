class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.17.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.17.1/sbr-macos-arm64.tar.gz"
      sha256 "050fbbc6a18811f236f29ff5f5e81a9111cd2c856113ac85ad3228e1083a473a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.17.1/sbr-linux-arm64.tar.gz"
      sha256 "ceb0b2b346c04dce8ade76fd43fd60dde6a527b1ab8bd4be785511140a78c319"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.17.1/sbr-linux-x86_64.tar.gz"
      sha256 "a1c0b803a63bf0aa6bd0afd5588f5e1a4f14dac1993136d4d9e8feea755ddecc"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
