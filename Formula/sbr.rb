class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.13.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.13.0/sbr-macos-arm64.tar.gz"
      sha256 "ce4b42cf6de9b4d6c5be3c16565ff5764f14ef734cf2635ffefe78230e588c73"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.13.0/sbr-linux-arm64.tar.gz"
      sha256 "d9f9c35da5561b7cba74a023ccd08d5acf839612c81e4e82c9eed08223348be2"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.13.0/sbr-linux-x86_64.tar.gz"
      sha256 "749c0b0ce6737d9cd7687f9f6fce2dd44f8daf43237386bbe2d89b54d263e1a7"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
