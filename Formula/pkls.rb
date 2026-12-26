class Pkls < Formula
  desc "Language server for Pkl"
  homepage "https://github.com/radiosilence/pkls"
  version "0.1.1"
  license all_of: ["MIT", "Apache-2.0"]
  on_macos do
    on_arm do
      url "https://github.com/radiosilence/pkls/releases/download/v0.1.1/pkls-aarch64-apple-darwin.tar.gz"
      sha256 "3232f617e19325bf5a21fcbc74585e340fdee78e9e9a6fa79e57dd99e5c02cb1"
    end
    on_intel do
      url "https://github.com/radiosilence/pkls/releases/download/v0.1.1/pkls-x86_64-apple-darwin.tar.gz"
      sha256 "f1b2347926841546455a741b2a54bf529f4e6ac188123febed3731e58fcf74d1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/pkls/releases/download/v0.1.1/pkls-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2f6c9df83666ac24b9ec7f070716fdbc2e145cf7ef9565e9c84c304fc4e8aaca"
    end
    on_intel do
      url "https://github.com/radiosilence/pkls/releases/download/v0.1.1/pkls-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7df0467be8beb985d086edb3a6de8a86d29d7b80fb4550e62eab25c480add9c1"
    end
  end
  def install
    bin.install "pkls"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/pkls --version")
  end
end
