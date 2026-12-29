class Watchwoman < Formula
  desc "Drop-in watchman replacement that doesn't eat your RAM"
  homepage "https://github.com/radiosilence/watchwoman"
  version "0.8.8"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/watchwoman/releases/download/v0.8.8/watchwoman-0.8.8-aarch64-apple-darwin.tar.gz"
    sha256 "7c16cd9f8c630a17f01c64ff27db75433db37ec8d64e999ea5376612d210c65b"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/radiosilence/watchwoman/releases/download/v0.8.8/watchwoman-0.8.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d8e52d1a8bcc47fc64bfba7ecd770724406a26f868d86fc152ce05e046a99cc8"
    else
      url "https://github.com/radiosilence/watchwoman/releases/download/v0.8.8/watchwoman-0.8.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "caabb7d6dd4219493ea5681280350da981d704a5077de79f472271e2f5e47b4c"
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
