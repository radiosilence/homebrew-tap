class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.7.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.7.1/sbr-macos-arm64.tar.gz"
      sha256 "61ea1619c4c9f32db2a0336efcae394c4fdc6476fde124cecc3cc48436c46300"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.7.1/sbr-linux-arm64.tar.gz"
      sha256 "d6fabeb33590eac6d26943953ff3d8cc41c0723c315a9955795d9380e5d6edfc"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.7.1/sbr-linux-x86_64.tar.gz"
      sha256 "647425f9c27a0055dde737eec6f8913dd8e0e21673d9cfeb8a6396548e646b61"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
