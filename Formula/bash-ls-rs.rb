class BashLsRs < Formula
  desc "Language server for bash, with ShellCheck and shfmt"
  homepage "https://github.com/radiosilence/bash-ls-rs"
  version "0.2.1"
  license "MIT"
  depends_on "shellcheck" => :recommended
  depends_on "shfmt" => :recommended
  on_macos do
    on_arm do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.2.1/bash-ls-rs-aarch64-apple-darwin.tar.gz"
      sha256 "dd955d7730296a07e37c3adc5c5fb85303d04b5ed518ff5290968c897c202665"
    end
    on_intel do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.2.1/bash-ls-rs-x86_64-apple-darwin.tar.gz"
      sha256 "431983ae669b13bc46acdcbb37788a65cf6cf41e3703f4a046874509716070db"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.2.1/bash-ls-rs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2de1d1bf7279ab5bfa9ce7fac3519fc276379083a14b6b2a7f256f0724b47461"
    end
    on_intel do
      url "https://github.com/radiosilence/bash-ls-rs/releases/download/v0.2.1/bash-ls-rs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5c73a1c68afaf16f9895d36dad48dadb81807f37b7acc5f759b297b74fd00350"
    end
  end
  def install
    bin.install "bash-ls-rs"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/bash-ls-rs --version")
  end
end
