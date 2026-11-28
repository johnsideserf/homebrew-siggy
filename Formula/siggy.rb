class Siggy < Formula
  desc "Terminal-based Signal messenger client"
  homepage "https://siggy.chat"
  license "GPL-3.0-only"
  version "1.15.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.15.1/siggy-v1.15.1-aarch64-apple-darwin.tar.gz"
      sha256 "70cbb6764d12f5412dd71f3403ad304dc7c22b11e7d83448edd8e5ec0be3b9f7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.15.1/siggy-v1.15.1-x86_64-apple-darwin.tar.gz"
      sha256 "cc728e813d8b73fdb10c867fdfafce2dede66973f0af02ed746b0407bfe5758a"
    end
  end

  on_linux do
    url "https://github.com/johnsideserf/siggy/archive/refs/tags/v1.15.1.tar.gz"
    sha256 "65f8ad94f569d478fca079984a792799e644c86a228576f0febf889220e14b55"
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
