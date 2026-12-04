class Macscope < Formula
  desc "Rootless btop-style system monitor for macOS"
  homepage "https://rbalage.github.io/macscope/"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rbalage/macscope/releases/download/v0.3.1/macscope"
      sha256 "614b8da5a3452c2b4194640a76f5044f7dfd1a63dd685e1f7540458e61979230"
    end

    on_intel do
      url "https://github.com/rbalage/macscope/archive/refs/tags/v0.3.1.tar.gz"
      sha256 "b277ecc4f1555a80cf1cee176abe61b41905570093366ba1a2347316c8d7ee01"
      depends_on "rust" => :build
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "macscope"
    else
      system "cargo", "install", *std_cargo_args
    end
  end

  test do
    assert_match "macscope", shell_output("#{bin}/macscope --version")
  end
end
