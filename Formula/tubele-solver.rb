class TubeleSolver < Formula
  desc "Solve Tubele, the London station guessing game, by elimination"
  homepage "https://github.com/radiosilence/tubele-solver"
  version "0.1.1"
  license "MIT"
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/radiosilence/tubele-solver/releases/download/v0.1.1/tubele-solver-macos-arm64.tar.gz"
    sha256 "ed698b2c647fa806d1452fc900a49e07363c923e96787fa48e36a11212c88c94"
  end
  on_linux do
    on_arm do
      url "https://github.com/radiosilence/tubele-solver/releases/download/v0.1.1/tubele-solver-linux-arm64.tar.gz"
      sha256 "87ce31d4722c27c18fa3e4b7c903178027256c012571b73d8620e874c231d86c"
    end
    on_intel do
      url "https://github.com/radiosilence/tubele-solver/releases/download/v0.1.1/tubele-solver-linux-x86_64.tar.gz"
      sha256 "65bc9abd8109cc5f7a3be28321def9d9ef2ab963e681326fd0562effe3ca18ae"
    end
  end
  def install
    bin.install "tubele-solver"
    generate_completions_from_executable(bin/"tubele-solver", "--completions")
  end
  def caveats
    "Playing the live game needs a Chromium-based browser (Chrome, Brave, Edge, Helium); set TUBELE_BROWSER to use another."
  end
  test do
    assert_match "tubele-solver", shell_output("#{bin}/tubele-solver --version")
  end
end
