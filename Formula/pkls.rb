class Pkls < Formula
  desc "Language server for Pkl"
  homepage "https://github.com/radiosilence/pkls"
  version "0.2.2"
  license all_of: ["MIT", "Apache-2.0"]
  on_macos do
    on_arm do
      url "https://github.com/radiosilence/pkls/releases/download/v0.2.2/pkls-aarch64-apple-darwin.tar.gz"
      sha256 "a6578b43425b86023a483448647425ff2cab88537a5954ef703085ec5013c5c8"
    end
    on_intel do
      url "https://github.com/radiosilence/pkls/releases/download/v0.2.2/pkls-x86_64-apple-darwin.tar.gz"
      sha256 "facbd9b096ad3ceaf9c4c58c89a44639cbdfcdf3bbb49c353c18eab0ab8664aa"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/pkls/releases/download/v0.2.2/pkls-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f51c0b0755b63486c4d459092f98b58901b3538758cfea523627f2608f32eec2"
    end
    on_intel do
      url "https://github.com/radiosilence/pkls/releases/download/v0.2.2/pkls-x86_64-unknown-linux-musl.tar.gz"
      sha256 "89d38cc37dc9d4a35dacf787497ef42d55a80e9673f73874b678994403ac1a2b"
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
