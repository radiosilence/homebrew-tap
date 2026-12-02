class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.6.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.6.0/sbr-macos-arm64.tar.gz"
      sha256 "63bb6db52764ee1837cced3f50149b1521ec5ece6a8bae9f20d4e7714e85b1e0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.6.0/sbr-linux-arm64.tar.gz"
      sha256 "41578c4f98cf6352c18a3b27fba38c71054c652794eb9b7b5b92bf652b4f3d5b"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.6.0/sbr-linux-x86_64.tar.gz"
      sha256 "09e2ac2763493a98eb3c0120db72df70a75e0ced78e55281f4fe8afd95a99044"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
