class Pkls < Formula
  desc "Language server for Pkl"
  homepage "https://github.com/radiosilence/pkls"
  version "0.2.3"
  license all_of: ["MIT", "Apache-2.0"]
  on_macos do
    on_arm do
      url "https://github.com/radiosilence/pkls/releases/download/v0.2.3/pkls-aarch64-apple-darwin.tar.gz"
      sha256 "d61b6ca792eeb2bb54ff3eb06615ac2c10ab4d9d5dfb6c387ac7962a02ac5513"
    end
    on_intel do
      url "https://github.com/radiosilence/pkls/releases/download/v0.2.3/pkls-x86_64-apple-darwin.tar.gz"
      sha256 "15ef1dbbd4fc9f911197166a35971dc34f18cd26291e56c7b83fa2687232b593"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/pkls/releases/download/v0.2.3/pkls-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3bbd6a0e06e6f064436f0c11b61650eae86edafb1b2f72099fc27bd9710c2f71"
    end
    on_intel do
      url "https://github.com/radiosilence/pkls/releases/download/v0.2.3/pkls-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b35c183c254e3cd2fb4445161c928cb161e49d00f05093c6c1ce54fa4cb1554d"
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
