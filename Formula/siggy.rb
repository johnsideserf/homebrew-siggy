class Siggy < Formula
  desc "Terminal-based Signal messenger client"
  homepage "https://siggy.chat"
  license "AGPL-3.0-only"
  version "1.22.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.22.0/siggy-v1.22.0-aarch64-apple-darwin.tar.gz"
      sha256 "48115bee03b32ad2373bf121cb637a41d79af5fe52c29acf0a17ed2561464b58"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.22.0/siggy-v1.22.0-x86_64-apple-darwin.tar.gz"
      sha256 "b5098e35802445cc3ec5ec8f2ab54ef69f03e4bd26924658bfa5446e14e2f509"
    end
  end

  on_linux do
    url "https://github.com/johnsideserf/siggy/archive/refs/tags/v1.22.0.tar.gz"
    sha256 "f45a88a3630897d70130b8d3caa060293d58d1214def261e68e993e77013626a"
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
