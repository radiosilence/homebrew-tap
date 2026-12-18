class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.17.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.17.0/sbr-macos-arm64.tar.gz"
      sha256 "50c3d5a14215be83ce109a98d7925d556bf768cf64f2c60acc72d4b9cfe10f02"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.17.0/sbr-linux-arm64.tar.gz"
      sha256 "3706028ba96fe45b99575d110c8f66a8964a3da1d6cbf28a3ebec15ef9a2f3ab"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.17.0/sbr-linux-x86_64.tar.gz"
      sha256 "7ea59212e1f92d6660594abe0913fcf2dc42a10016dc73734727b8fd38b8b2d6"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
