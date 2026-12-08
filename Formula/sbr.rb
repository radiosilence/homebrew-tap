class Sbr < Formula
  desc "Proxy compatible with sing-box configurations"
  homepage "https://sbr.blit.cc"
  version "0.8.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.8.3/sbr-macos-arm64.tar.gz"
      sha256 "d21ea71d1ca94cac2f34f1ac131fea4e5bd68f498081fdb86edf1ffe1dbf0a94"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/radiosilence/sbr/releases/download/v0.8.3/sbr-linux-arm64.tar.gz"
      sha256 "a69dd528a690ec5e762049e49bb69adadb258e8b877108a9e69cb7fbda52ff75"
    end
    on_intel do
      url "https://github.com/radiosilence/sbr/releases/download/v0.8.3/sbr-linux-x86_64.tar.gz"
      sha256 "4826eaf4da3a5bd49b9320b8dbe51162e859c627828c7ada71f1512205a25537"
    end
  end

  def install
    bin.install "sbr"
  end

  test do
    assert_match "sbr version #{version}", shell_output("#{bin}/sbr version")
  end
end
