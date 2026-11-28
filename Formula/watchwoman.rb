class Watchwoman < Formula
  desc "Drop-in watchman replacement that doesn't eat your RAM"
  homepage "https://github.com/radiosilence/watchwoman"
  version "0.8.4"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/watchwoman/releases/download/v0.8.4/watchwoman-0.8.4-aarch64-apple-darwin.tar.gz"
    sha256 "63d8d8f3393792cab4fed5c69e0bfdda8377960ad386d296ce8fa69c5d22f38b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/radiosilence/watchwoman/releases/download/v0.8.4/watchwoman-0.8.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "da5c9effbdfa6eb691844a4f1f339e7f4a1a19f3e7325ab513973e1feabd555e"
    else
      url "https://github.com/radiosilence/watchwoman/releases/download/v0.8.4/watchwoman-0.8.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c7f9fd50877a4ccfcb6b6f2c5d933ece8f19d0a2655453a63f125ce2e5e5c339"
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
