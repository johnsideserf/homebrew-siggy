class Siggy < Formula
  desc "Terminal-based Signal messenger client"
  homepage "https://siggy.chat"
  license "GPL-3.0-only"
  version "1.18.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.18.0/siggy-v1.18.0-aarch64-apple-darwin.tar.gz"
      sha256 "2de1e0c596b948432298ffdad0c2ce25b92913b5a1f435f8369eef2380c3ea0a"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.18.0/siggy-v1.18.0-x86_64-apple-darwin.tar.gz"
      sha256 "79676923b6ae569d5cee386dc6dedf7a4e372a461b6c010a59dd0bdad6eb357e"
    end
  end

  on_linux do
    url "https://github.com/johnsideserf/siggy/archive/refs/tags/v1.18.0.tar.gz"
    sha256 "093ff15a50c4e3a0c2752dffcb8bf20438527f2dd526ad8f19a434cccfd3af30"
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
