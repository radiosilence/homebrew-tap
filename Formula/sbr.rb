class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.11.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.11.0/sbr-macos-arm64.tar.gz"
      sha256 "4701ddf1de73030135a42fc8b6d05526836a42deff118978919608d27afc9be0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.11.0/sbr-linux-arm64.tar.gz"
      sha256 "e644f49f27ac761068bd766a80ff2e54290253fcba3884837aea60f6e423088e"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.11.0/sbr-linux-x86_64.tar.gz"
      sha256 "dbe39ccc84a94659f75a966b31798dbe37adea2675fd89503c9b0eb9bf24230b"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
