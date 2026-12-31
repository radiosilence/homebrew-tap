class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.17.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.17.4/sbr-macos-arm64.tar.gz"
      sha256 "59cb6189968c44a78a88181bab5112821da7b27f98f338b81f3824e586fadbbf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.17.4/sbr-linux-arm64.tar.gz"
      sha256 "f80ed90fb056d077db956c7958655b2df957de53f5a917f8eeeaf00867d93d08"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.17.4/sbr-linux-x86_64.tar.gz"
      sha256 "ddd307975a6fc9c9283a05eb4d285992ff6230485fcc77638ed5f98f2ea2bfaa"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
