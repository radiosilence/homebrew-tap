class Pkls < Formula
  desc "Language server for Pkl"
  homepage "https://github.com/radiosilence/pkls"
  version "0.2.1"
  license all_of: ["MIT", "Apache-2.0"]
  on_macos do
    on_arm do
      url "https://github.com/radiosilence/pkls/releases/download/v0.2.1/pkls-aarch64-apple-darwin.tar.gz"
      sha256 "ba43519298919199a2334509cc687b105c34970675ba49369543109595734536"
    end
    on_intel do
      url "https://github.com/radiosilence/pkls/releases/download/v0.2.1/pkls-x86_64-apple-darwin.tar.gz"
      sha256 "5762449fe96ec5319e22741408d5f57a309569f38dcd50cd0d131ee7ef65f8ed"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/pkls/releases/download/v0.2.1/pkls-aarch64-unknown-linux-musl.tar.gz"
      sha256 "910231c41d5599ee661fec505502995260f71b00a0aa7b709ff4a70f7b3dd674"
    end
    on_intel do
      url "https://github.com/radiosilence/pkls/releases/download/v0.2.1/pkls-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3747687e2be3e2a2ae75fab9f52944c1811946c6a551b638b20c4bc58d861c4a"
    end
  end
  def install
    bin.install "pkls"
    generate_completions_from_executable(bin/"pkls", "completions")
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/pkls --version")
  end
end
