class Watchwoman < Formula
  desc "Drop-in watchman replacement that doesn't eat your RAM"
  homepage "https://github.com/radiosilence/watchwoman"
  version "0.8.7"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/watchwoman/releases/download/v0.8.7/watchwoman-0.8.7-aarch64-apple-darwin.tar.gz"
    sha256 "b75ad74c58d70ee1b74f1f629c49b086e086f26dca97762fa992fa9a34a015a9"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/radiosilence/watchwoman/releases/download/v0.8.7/watchwoman-0.8.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e814a5132b1124e05b8a167f9ecd4d28b6df9fdff392582cf79b997558317ea2"
    else
      url "https://github.com/radiosilence/watchwoman/releases/download/v0.8.7/watchwoman-0.8.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6c6c16ae547c51ac34b4cf0bef85d37b97b92b7bc0342eed66d2c492c1899891"
    end
  end

  def install
    %w[watchwoman watchman watchman-wait watchman-make watchman-diag watchmanctl].each do |b|
      bin.install b
    end
  end

  def caveats
    <<~EOS
      watchwoman ships a `watchman` binary for drop-in compatibility.
      If you previously installed facebook/fb's watchman, uninstall it
      and make sure #{HOMEBREW_PREFIX}/bin comes first on your PATH:

        brew uninstall --ignore-dependencies watchman || true
        which watchman   # should resolve to #{HOMEBREW_PREFIX}/bin/watchman

      See https://github.com/radiosilence/watchwoman/blob/main/docs/REPLACING_WATCHMAN.md
    EOS
  end

  test do
    assert_match "watchwoman", shell_output("#{bin}/watchwoman --version")
    assert_match "watchwoman", shell_output("#{bin}/watchman --version")
  end
end
