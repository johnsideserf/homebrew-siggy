class Siggy < Formula
  desc "Terminal-based Signal messenger client"
  homepage "https://siggy.chat"
  license "GPL-3.0-only"
  version "1.16.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.16.1/siggy-v1.16.1-aarch64-apple-darwin.tar.gz"
      sha256 "c752306020bde314244a9ca8076f13520194f12a180e42262700902a6d555739"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.16.1/siggy-v1.16.1-x86_64-apple-darwin.tar.gz"
      sha256 "f2a0abeb125980cc0494fc84fa96a2e1c7e23288e156ebc768b47ff681ebeee4"
    end
  end

  on_linux do
    url "https://github.com/johnsideserf/siggy/archive/refs/tags/v1.16.1.tar.gz"
    sha256 "82a2b00d2d15bf27b562618a5503e18029ed38e71d3379cf7e2f6d68ad80bd74"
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
