class Siggy < Formula
  desc "Terminal-based Signal messenger client"
  homepage "https://siggy.chat"
  license "GPL-3.0-only"
  version "1.17.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.17.0/siggy-v1.17.0-aarch64-apple-darwin.tar.gz"
      sha256 "f1d24b52c87aa8aacf113b83d456a7f763dd5c3b9a5e94b9bd8c1049a7f4b2ce"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.17.0/siggy-v1.17.0-x86_64-apple-darwin.tar.gz"
      sha256 "e164c49ad778647ebc94557cab21d92118e2b4faf691748a466dc17ba829c4e8"
    end
  end

  on_linux do
    url "https://github.com/johnsideserf/siggy/archive/refs/tags/v1.17.0.tar.gz"
    sha256 "ced96e763ba83bf4c47f076a00fa9a26eceb9b87c15f121ca936b7771120a6cb"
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
