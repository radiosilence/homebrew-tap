class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.17.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.17.3/sbr-macos-arm64.tar.gz"
      sha256 "c451419afec14728da1856d14b96d31c37df2e988bce90932d44a0ce1cdfdfe3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.17.3/sbr-linux-arm64.tar.gz"
      sha256 "52cc3ea6e24b263fee8f897724e6cca0c1afdf9ae9bf58c1b73939b5edf8d190"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.17.3/sbr-linux-x86_64.tar.gz"
      sha256 "3108432cdc8d327e697591e7bb37afd5acdf3f43cfdec13e4a258ce797d9e091"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
