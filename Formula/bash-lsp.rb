class BashLsp < Formula
  desc "Language server for bash, with ShellCheck and shfmt"
  homepage "https://github.com/radiosilence/bash-lsp"
  version "0.1.0"
  license "MIT"
  depends_on "shellcheck" => :recommended
  depends_on "shfmt" => :recommended
  on_macos do
    on_arm do
      url "https://github.com/radiosilence/bash-lsp/releases/download/v0.1.0/bash-lsp-aarch64-apple-darwin.tar.gz"
      sha256 "83d86a7b35d0be72157c0b543f18a47185068041967cb2138b97d0b5d2886ccc"
    end
    on_intel do
      url "https://github.com/radiosilence/bash-lsp/releases/download/v0.1.0/bash-lsp-x86_64-apple-darwin.tar.gz"
      sha256 "5ce259e992c6ee1cabcfab1bf74b3d53db1687936ee2837de3054afd829ba54d"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/bash-lsp/releases/download/v0.1.0/bash-lsp-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8996a8ee1052d2a74d17511fc395671a3f7904c4a4fc9b77c12776ae265e3c12"
    end
    on_intel do
      url "https://github.com/radiosilence/bash-lsp/releases/download/v0.1.0/bash-lsp-x86_64-unknown-linux-musl.tar.gz"
      sha256 "47eed69f8fac23349e768ef29ac52d5fee56d2b68ae472932b0c270b5840424b"
    end
  end
  def install
    bin.install "bash-lsp"
  end
  test do
    assert_match version.to_s, shell_output("#{bin}/bash-lsp --version")
  end
end
