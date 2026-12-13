class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.14.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.14.0/sbr-macos-arm64.tar.gz"
      sha256 "134ada7a994dc6e8bf708ea6ceec3e051d42f2b9555227f9aed5884bc666ab27"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.14.0/sbr-linux-arm64.tar.gz"
      sha256 "e8ebf46e7025372da7f16c4c09f26d4514b70d54f8505f939bf5c4c6b74ec24b"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.14.0/sbr-linux-x86_64.tar.gz"
      sha256 "ef567c66d7ba5b0787951a3f79105e594b9651165c38c27f9f76e96378c2b193"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
