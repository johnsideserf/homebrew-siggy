class Siggy < Formula
  desc "Terminal-based Signal messenger client"
  homepage "https://siggy.chat"
  license "GPL-3.0-only"
  version "1.18.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.18.1/siggy-v1.18.1-aarch64-apple-darwin.tar.gz"
      sha256 "aaed853f364578c9c3eca53d8e2a33c7bd0a73cca037133d7a3b677346fc0e56"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.18.1/siggy-v1.18.1-x86_64-apple-darwin.tar.gz"
      sha256 "81a2015c08c077345b4ff9794d14b9f6589e005c9348e3dad8706073ae056ab1"
    end
  end

  on_linux do
    url "https://github.com/johnsideserf/siggy/archive/refs/tags/v1.18.1.tar.gz"
    sha256 "9a7463b2d90ff72beb018cadd093e65aa143fa4a70234f6b92d878cbd417194c"
    depends_on "rust" => :build
  end

  def install
    if build.head? || OS.linux?
      system "cargo", "install", *std_cargo_args
    else
      bin.install "siggy"
    end
  end

  test do
    assert_match "siggy", shell_output("#{bin}/siggy --version")
  end
end
