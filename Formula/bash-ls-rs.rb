class BashLsRs < Formula
  desc "Language server for bash, with ShellCheck and shfmt"
  homepage "https://github.com/radiosilence/bash-ls-rs"
  version "0.4.0"
  license "MIT"
  depends_on "shellcheck" => :recommended
  depends_on "shfmt" => :recommended
  on_macos do
    on_arm do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.4.0/bash-ls-rs-aarch64-apple-darwin.tar.gz"
      sha256 "2b96d08b5cc3b62c6e8c1c70c4d6bcfc305e5de057a66e9584447e03f17b08ca"
    end
    on_intel do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.4.0/bash-ls-rs-x86_64-apple-darwin.tar.gz"
      sha256 "4687531ec32f561af8a7a083af432a671854cdc9c9adca147305fd81e26f4de4"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.4.0/bash-ls-rs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5993f79e1272067bf584c68f2154e8529fae5bd8b675cb5b9dc99b61680783fd"
    end
    on_intel do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.4.0/bash-ls-rs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6b97073f4ec01ae21d9ceeefa9f9c2ef464649bea7cdb6cc820ac5f71ae057e5"
    end
  end
  def install
    bin.install "bash-ls-rs"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/bash-ls-rs --version")
  end
end
