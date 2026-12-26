class BashLsRs < Formula
  desc "Language server for bash, with ShellCheck and shfmt"
  homepage "https://github.com/radiosilence/bash-ls-rs"
  version "0.2.0"
  license "MIT"
  depends_on "shellcheck" => :recommended
  depends_on "shfmt" => :recommended
  on_macos do
    on_arm do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.2.0/bash-ls-rs-aarch64-apple-darwin.tar.gz"
      sha256 "f0901a0178ac8bbb560aeeadd855bdebd2406138291b7ce5f2c217667e577f20"
    end
    on_intel do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.2.0/bash-ls-rs-x86_64-apple-darwin.tar.gz"
      sha256 "f462b11675d9020c7c25aff3569913998a1a5ac6070cefd4c1fb825ede66f056"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.2.0/bash-ls-rs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "339778ea061d41fa6232d9ea8ab0e4567dfd78519353654d8d30d920268f020c"
    end
    on_intel do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.2.0/bash-ls-rs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5309eaa373517754cf22378e72ec845f490fd1e27b80a801bf2f7488dbe48a2b"
    end
  end
  def install
    bin.install "bash-ls-rs"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/bash-ls-rs --version")
  end
end
