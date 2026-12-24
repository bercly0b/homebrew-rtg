class Rtg < Formula
  desc "RTG — a fast Telegram TUI client for the terminal, written in Rust"
  homepage "https://rozov1.xyz/projects/rtg/"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bercly0b/rtg/releases/download/v0.3.0/rtg-tui-aarch64-apple-darwin.tar.xz"
      sha256 "44ab2127d070920ac7a256edd7f7fa549ca075983793fa981347015762d2ad37"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bercly0b/rtg/releases/download/v0.3.0/rtg-tui-x86_64-apple-darwin.tar.xz"
      sha256 "a9d003976af3ad804dca33424b439004e44460e6e7f2f3b8b1cb2f0a162bfd24"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bercly0b/rtg/releases/download/v0.3.0/rtg-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0eaf246fed776ebd92e35329d9467c52be0b1f063f4471c33a1d475abe934c92"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bercly0b/rtg/releases/download/v0.3.0/rtg-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "7a6f3bf7c62dc844b1a349fd071ea58fd6ac72e4b0104b7c25f2536d8f3629b5"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
    "x86_64-pc-windows-gnu":     {},
    "x86_64-unknown-linux-gnu":  {},
  }.freeze

  def target_triple
    cpu = Hardware::CPU.arm? ? "aarch64" : "x86_64"
    os = OS.mac? ? "apple-darwin" : "unknown-linux-gnu"

    "#{cpu}-#{os}"
  end

  def install_binary_aliases!
    BINARY_ALIASES[target_triple.to_sym].each do |source, dests|
      dests.each do |dest|
        bin.install_symlink bin/source.to_s => dest
      end
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "rtg"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "rtg"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "rtg"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "rtg"
    end

    install_binary_aliases!

    # Homebrew will automatically install these, so we don't need to do that
    doc_files = Dir["README.*", "readme.*", "LICENSE", "LICENSE.*", "CHANGELOG.*"]
    leftover_contents = Dir["*"] - doc_files

    # Install any leftover files in pkgshare; these are probably config or
    # sample files.
    pkgshare.install(*leftover_contents) unless leftover_contents.empty?
  end
end
