class Siggy < Formula
  desc "Terminal-based Signal messenger client"
  homepage "https://siggy.chat"
  license "GPL-3.0-only"
  version "1.19.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.19.0/siggy-v1.19.0-aarch64-apple-darwin.tar.gz"
      sha256 "b88326e234ba0483d7540e0e5b0846fe741eab9f2963ba4f7c0a4b2f1270eb5b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.19.0/siggy-v1.19.0-x86_64-apple-darwin.tar.gz"
      sha256 "ff04bc54ebbf55a8b70cb0e26061ee800c314ecbbf7e76a39c62e28053d5b607"
    end
  end

  on_linux do
    url "https://github.com/johnsideserf/siggy/archive/refs/tags/v1.19.0.tar.gz"
    sha256 "ac49007d3a07d527d07585c350003130efa24279b121e9851067815fd88d6321"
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
