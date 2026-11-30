class Siggy < Formula
  desc "Terminal-based Signal messenger client"
  homepage "https://siggy.chat"
  license "GPL-3.0-only"
  version "1.16.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.16.0/siggy-v1.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "950e8204f8401829594b017b81647a4abce7ce7cc548c193193ba54ed4ecba46"
    end
    if Hardware::CPU.intel?
      url "https://github.com/johnsideserf/siggy/releases/download/v1.16.0/siggy-v1.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "aeabfa3e44391ce67129bdcbe88197a93f8f2c60478899d00837df130ef12a34"
    end
  end

  on_linux do
    url "https://github.com/johnsideserf/siggy/archive/refs/tags/v1.16.0.tar.gz"
    sha256 "7278c32c1d59cb06f2f6d35d24b259350715d82c7d282606ae993d51a12c895d"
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
