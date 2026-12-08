class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.9.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.9.0/sbr-macos-arm64.tar.gz"
      sha256 "cd3aef56c4c46aeb4d475e9a84d8e29054ac18fc21be5db0ac48b7937f882a3c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.9.0/sbr-linux-arm64.tar.gz"
      sha256 "c461e7357cba503d82e97d7f7abf196be3e645774e8cf0a98be49761c34d44cb"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.9.0/sbr-linux-x86_64.tar.gz"
      sha256 "cc9e00e7f487099f3a8e8fb336f464465ca48b0063fd072433a9abc320812ec8"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
