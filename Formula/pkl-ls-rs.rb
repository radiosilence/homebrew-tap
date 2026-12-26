class PklLsRs < Formula
  desc "Language server for Pkl"
  homepage "https://github.com/radiosilence/pkl-ls-rs"
  version "0.1.0"
  license all_of: ["MIT", "Apache-2.0"]
  on_macos do
    on_arm do
      url "https://github.com/radiosilence/pkl-ls-rs/releases/download/v0.1.0/pkl-ls-rs-aarch64-apple-darwin.tar.gz"
      sha256 "d8ecb640d7ccf12a563a94f92ab61040c026fab144e889d10b5726a21f0fca13"
    end
    on_intel do
      url "https://github.com/radiosilence/pkl-ls-rs/releases/download/v0.1.0/pkl-ls-rs-x86_64-apple-darwin.tar.gz"
      sha256 "78713a7014b1add625ea683e289f014e17b8cec8976ee59abc1e6eefeda58f5c"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/pkl-ls-rs/releases/download/v0.1.0/pkl-ls-rs-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2ca8815dfcf083e6f815b0a81a6f4abb94ba7c034748fea33335afc3d571a2c2"
    end
    on_intel do
      url "https://github.com/radiosilence/pkl-ls-rs/releases/download/v0.1.0/pkl-ls-rs-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e1ea23145d9ac2a7331a5a633056cba656b3e6b0fafe97f7d862a432aca3343a"
    end
  end
  def install
    bin.install "pkl-ls-rs"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/pkl-ls-rs --version")
  end
end
