class Siggy < Formula
  desc "Terminal-based Signal messenger client"
  homepage "https://siggy.chat"
  license "GPL-3.0-only"
  version "1.17.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.17.1/siggy-v1.17.1-aarch64-apple-darwin.tar.gz"
      sha256 "6620d756042f972cc70b5bf6391eca755869532b3e2f4ca761ba9364c285ba08"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.17.1/siggy-v1.17.1-x86_64-apple-darwin.tar.gz"
      sha256 "e2260582e6e283fd0d34edc6e937ca835f7687e4dce6117c5ed0874d7a5f1315"
    end
  end

  on_linux do
    url "https://github.com/johnsideserf/siggy/archive/refs/tags/v1.17.1.tar.gz"
    sha256 "98b601c2be22c4444fbac86da05a7951209c6b22b5bd0ff0ee1190f5c2def342"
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
