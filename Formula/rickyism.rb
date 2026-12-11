class Rickyism < Formula
  desc "Print a Rickyism of the day"
  homepage "https://github.com/radiosilence/rickyisms"
  version "0.1.1"
  license all_of: ["MIT", "CC-BY-SA-3.0"]
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/rickyisms/releases/download/v0.1.1/rickyism-macos-arm64.tar.gz"
    sha256 "c3051b8cb108841afd6fdc7abdcb3b94c84b9b69acfdc534985d21ef8fea7722"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/rickyisms/releases/download/v0.1.1/rickyism-linux-arm64.tar.gz"
      sha256 "b5e242ea301ba16d914ef468c9585c4af284dfa8136b0dd582ab7668f77caeb1"
    end
    on_intel do
      url "https://github.com/radiosilence/rickyisms/releases/download/v0.1.1/rickyism-linux-x86_64.tar.gz"
      sha256 "3e99d0dfd947b635d482c4ca4c30b9b5391393c3441189c5e323d162d7636ca8"
    end
  end
  def install
    bin.install "rickyism"
    generate_completions_from_executable(bin/"rickyism", "--completions")
  end
  test do
    assert_match "rickyism", shell_output("#{bin}/rickyism --version")
  end
end
