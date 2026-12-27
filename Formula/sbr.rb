class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.17.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.17.2/sbr-macos-arm64.tar.gz"
      sha256 "d5db92a6be1e957c39612acf444c29e6fd650a02216c23aac7dac3e379e4638b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.17.2/sbr-linux-arm64.tar.gz"
      sha256 "8e941b890e0e580132b2943d2c7000b3138639ed650b6fcf3fddf538ac8ddc1e"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.17.2/sbr-linux-x86_64.tar.gz"
      sha256 "55f1b87fdb7b8b9ec84266623ced769a751ede89c243980c7511b7663e29d1be"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
