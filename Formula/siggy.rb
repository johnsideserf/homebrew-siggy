class Siggy < Formula
  desc "Terminal-based Signal messenger client"
  homepage "https://siggy.chat"
  license "AGPL-3.0-only"
  version "1.21.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.21.1/siggy-v1.21.1-aarch64-apple-darwin.tar.gz"
      sha256 "e8f82fcb4b2aa2d5d288e8eb5aa4164eb18a997caca2ded6920f5da4670eda05"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.21.1/siggy-v1.21.1-x86_64-apple-darwin.tar.gz"
      sha256 "3d14455c56d9660c9098af337ff63a401a22edc76d559278ee139436b457b9e2"
    end
  end

  on_linux do
    url "https://github.com/johnsideserf/siggy/archive/refs/tags/v1.21.1.tar.gz"
    sha256 "a8072240addfd8a38538b7b69a59faa04bcbd26a333a2d71e6c8e38eef27657f"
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
