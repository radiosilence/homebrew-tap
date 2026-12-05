class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.8.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.8.1/sbr-macos-arm64.tar.gz"
      sha256 "a2f4a28ef46dff6c3e6276a7af8144b88711731b8a65e14226480513bf28f29e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.8.1/sbr-linux-arm64.tar.gz"
      sha256 "d4f147e581a4a4efaf76df565f64018dae39bb9477104ff46f4bc732f8e0ed6e"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.8.1/sbr-linux-x86_64.tar.gz"
      sha256 "6a95f3d7afaf12d76cb31421af2511a9f30ab4523e714e10c7c4da41c0893fa6"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
