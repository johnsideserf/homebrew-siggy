class Siggy < Formula
  desc "Terminal-based Signal messenger client"
  homepage "https://siggy.chat"
  license "GPL-3.0-only"
  version "1.20.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.20.0/siggy-v1.20.0-aarch64-apple-darwin.tar.gz"
      sha256 "54ecac7fdd07adf75f576bcdd7f9fb88145fbaa50b9a5da84e23471e1b5aed62"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.20.0/siggy-v1.20.0-x86_64-apple-darwin.tar.gz"
      sha256 "b525ac013bf1c732e355fed365f9b7433a8d9777ed8a30dca30bf56cd616aa93"
    end
  end

  on_linux do
    url "https://github.com/johnsideserf/siggy/archive/refs/tags/v1.20.0.tar.gz"
    sha256 "a08174d2ef4afaf8eb26dab097c9eb92161aaee67f415a3e95f8831e91e6a4a5"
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
