class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.6.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.6.2/sbr-macos-arm64.tar.gz"
      sha256 "ad14bdb14ef223e00c0935f799f08879e0104f8163fe8c57a9dd2a545ec59be1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.6.2/sbr-linux-arm64.tar.gz"
      sha256 "9070c2cdfe01f0c71e9abde8ef340b3ac11032be761518119ce1c0c693e873b9"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.6.2/sbr-linux-x86_64.tar.gz"
      sha256 "a0d1a4de38ca3d001847ec181c401c9021cd37ecce83d01baa30326c8c55fc7c"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
