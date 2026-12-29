class Pkls < Formula
  desc "Language server for Pkl"
  homepage "https://github.com/radiosilence/pkls"
  version "0.2.4"
  license all_of: ["MIT", "Apache-2.0"]
  on_macos do
    on_arm do
      url "https://github.com/radiosilence/pkls/releases/download/v0.2.4/pkls-aarch64-apple-darwin.tar.gz"
      sha256 "89f281eb07632417099d70a976843b547d2af5b936570624ad46ec85cc42f2d6"
    end
    on_intel do
      url "https://github.com/radiosilence/pkls/releases/download/v0.2.4/pkls-x86_64-apple-darwin.tar.gz"
      sha256 "277f182ac4ebb5549833f49b84504606340c1f40aa1cad4346876c35a1377427"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/pkls/releases/download/v0.2.4/pkls-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b4c0f0e45ff04e2b041d47830227a1790c289d443f7941aa20f292fc5c4e4770"
    end
    on_intel do
      url "https://github.com/radiosilence/pkls/releases/download/v0.2.4/pkls-x86_64-unknown-linux-musl.tar.gz"
      sha256 "77cac1b11d8c2e0dd56746d925fe3eeccfb3d74c07e3611b2675842c88732edd"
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
