class Macscope < Formula
  desc "Rootless btop-style system monitor for macOS"
  homepage "https://rbalage.github.io/macscope/"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rbalage/macscope/releases/download/v0.3.0/macscope"
      sha256 "234dddb7870339299f1b92ce19967d01fded30de953194808ec7ac34c85ea93d"
    end

    on_intel do
      url "https://github.com/rbalage/macscope/archive/refs/tags/v0.3.0.tar.gz"
      sha256 "fb7eee53376b9a72f3a952ab4d43378cfd49525cd5a5efa299b8a7b711d813e7"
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
