class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.6.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.6.1/sbr-macos-arm64.tar.gz"
      sha256 "7fccceff023ecb50ed8b396063a1dfd7be75d93d7dcda73ce737af0ea6f575cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.6.1/sbr-linux-arm64.tar.gz"
      sha256 "57a99e9eb19eecafcf4ba1a0e1443243feda7195d80b6fa5b6898695cf53566f"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.6.1/sbr-linux-x86_64.tar.gz"
      sha256 "f3ef1b27d6dfd9e4d333298a1f06cc9a76fba7ae8a1a2902c451f19241dec1fb"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
