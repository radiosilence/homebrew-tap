class Watchwoman < Formula
  desc "Drop-in watchman replacement that doesn't eat your RAM"
  homepage "https://github.com/radiosilence/watchwoman"
  version "0.8.6"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/watchwoman/releases/download/v0.8.6/watchwoman-0.8.6-aarch64-apple-darwin.tar.gz"
    sha256 "6a5fe1fe853a1d2a8e8997e644d36ef4fb4bb2a8c7f4567985d72f20fd500bf2"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/radiosilence/watchwoman/releases/download/v0.8.6/watchwoman-0.8.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d120580443ee50079dab08bcc4cf85b1da982bf71f2b5845e4fb3c3a239b338a"
    else
      url "https://github.com/radiosilence/watchwoman/releases/download/v0.8.6/watchwoman-0.8.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0883929c9c384e67f6656ce8b437a98984a9ca1a36703e300bfc5cfb831f6df3"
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
