class Siggy < Formula
  desc "Terminal-based Signal messenger client"
  homepage "https://siggy.chat"
  license "AGPL-3.0-only"
  version "1.22.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.22.1/siggy-v1.22.1-aarch64-apple-darwin.tar.gz"
      sha256 "ebd7ed3edf7cd00cdcb27b2bd4a7023770c6bafc68d1db4e120ef70605570f0f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.22.1/siggy-v1.22.1-x86_64-apple-darwin.tar.gz"
      sha256 "623e98b6ea04cef157dd47f0dcb3ca8bd5a002ad5d88672ea6fa422ebf0755ad"
    end
  end

  on_linux do
    url "https://github.com/johnsideserf/siggy/archive/refs/tags/v1.22.1.tar.gz"
    sha256 "e89f47f0e437c28316fffef6b934704029733323a85a35975476198f1f8bc257"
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
