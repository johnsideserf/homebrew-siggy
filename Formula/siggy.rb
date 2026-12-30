class Siggy < Formula
  desc "Terminal-based Signal messenger client"
  homepage "https://siggy.chat"
  license "AGPL-3.0-only"
  version "1.21.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.21.0/siggy-v1.21.0-aarch64-apple-darwin.tar.gz"
      sha256 "8c547363a070e0de72f03bd5d02aa55b2fd5bf2525f75d7ceded1adaf8977f7c"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.21.0/siggy-v1.21.0-x86_64-apple-darwin.tar.gz"
      sha256 "ca28779638900b2676300e0c996fb6f9e721cf34eee688842118ae0d60273670"
    end
  end

  on_linux do
    url "https://github.com/johnsideserf/siggy/archive/refs/tags/v1.21.0.tar.gz"
    sha256 "b74e3f5aa939fbfa5e2789c379897b269c321a591bf8171b3874f2b779440a7b"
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
