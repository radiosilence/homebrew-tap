class BashLsRs < Formula
  desc "Language server for bash, with ShellCheck and shfmt"
  homepage "https://github.com/radiosilence/bash-ls-rs"
  version "0.4.2"
  license "MIT"
  depends_on "shellcheck" => :recommended
  depends_on "shfmt" => :recommended
  on_macos do
    on_arm do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.4.2/bash-ls-rs-aarch64-apple-darwin.tar.gz"
      sha256 "604f4f4aacbe17f28c186e09b73d90044be5afa4a3dafd359676213ae0cb59d1"
    end
    on_intel do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.4.2/bash-ls-rs-x86_64-apple-darwin.tar.gz"
      sha256 "c008f76f4e5e6f56aa772719880e525ff4c9a92838e5770b4dbfbef6bc233910"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.4.2/bash-ls-rs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cb4c4fff075d722d3036675328910efa25ab8d9f73048e10b6c8f06a8a532a1f"
    end
    on_intel do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.4.2/bash-ls-rs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8be477f4cfea10d851cfb278c89882de4ea9cbe72878442a177d348731b084e4"
    end
  end
  def install
    bin.install "bash-ls-rs"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/bash-ls-rs --version")
  end
end
