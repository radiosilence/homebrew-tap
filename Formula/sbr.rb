class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.8.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.8.2/sbr-macos-arm64.tar.gz"
      sha256 "abfce3eb4fb667c1052368972d8479d1667b4b01571171725699ab737ab1b641"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.8.2/sbr-linux-arm64.tar.gz"
      sha256 "f1cc21d4a6c28f7df0885df9586fd3a1332ffc88d82ba5129e50784bb7a2ba6d"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.8.2/sbr-linux-x86_64.tar.gz"
      sha256 "d312aa12f1a29b793553c488d2b31efd84125c64571df665f84020aecd239f3b"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
