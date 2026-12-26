class BashLsRs < Formula
  desc "Language server for bash, with ShellCheck and shfmt"
  homepage "https://github.com/radiosilence/bash-ls-rs"
  version "0.2.2"
  license "MIT"
  depends_on "shellcheck" => :recommended
  depends_on "shfmt" => :recommended
  on_macos do
    on_arm do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.2.2/bash-ls-rs-aarch64-apple-darwin.tar.gz"
      sha256 "1afd702a84c55e10073fb7248621d07bd4f94c2c4aeb04782e0d93c7cef81aa8"
    end
    on_intel do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.2.2/bash-ls-rs-x86_64-apple-darwin.tar.gz"
      sha256 "50b525d2c2b45da69f64ea0ee8c8ac4a7529384b1c3c87e9c035786a5659ab64"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.2.2/bash-ls-rs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "66e8b83618ed9823ae6bddcac1a0fac39c122ea416b9cd9b9fafe4cf27fd6e14"
    end
    on_intel do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.2.2/bash-ls-rs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "68095c8769af01f73ea86abde9327467ea7904ce5e95081d722a290ab34155cc"
    end
  end
  def install
    bin.install "bash-ls-rs"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/bash-ls-rs --version")
  end
end
