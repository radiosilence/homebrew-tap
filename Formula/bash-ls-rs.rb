class BashLsRs < Formula
  desc "Language server for bash, with ShellCheck and shfmt"
  homepage "https://github.com/radiosilence/bash-ls-rs"
  version "0.4.1"
  license "MIT"
  depends_on "shellcheck" => :recommended
  depends_on "shfmt" => :recommended
  on_macos do
    on_arm do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.4.1/bash-ls-rs-aarch64-apple-darwin.tar.gz"
      sha256 "f54722a2c15b1dfcfe9fdb6af28c9d5218338f7987dc96724e9924e774dcfc2c"
    end
    on_intel do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.4.1/bash-ls-rs-x86_64-apple-darwin.tar.gz"
      sha256 "dc48ad4cd357ad1fe16d8218bb1863d4505b827f50a097463fa95dbae8431291"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.4.1/bash-ls-rs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2f011b2068c8ab77ac6681b6653e222585cfeceb1aac1b2cc76ab4305ec4c1f4"
    end
    on_intel do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.4.1/bash-ls-rs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "02cefb212e8fd23e45505ec0c59e990a8b4dc4eb899ec1d95341272cfbfd6fa9"
    end
  end
  def install
    bin.install "bash-ls-rs"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/bash-ls-rs --version")
  end
end
