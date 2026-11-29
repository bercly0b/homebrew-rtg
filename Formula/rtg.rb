class Rtg < Formula
  desc "RTG — a fast Telegram TUI client for the terminal, written in Rust"
  homepage "https://rozov1.xyz/projects/rtg/"
  version "0.1.20"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bercly0b/rtg/releases/download/v0.1.20/rtg-tui-aarch64-apple-darwin.tar.xz"
      sha256 "ae0c9c74bbb2599465ece7fe92bc2db2b886a3c5b088f809a540946d37f1ccad"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bercly0b/rtg/releases/download/v0.1.20/rtg-tui-x86_64-apple-darwin.tar.xz"
      sha256 "e03ff16282d1a060a8813d8996bb8a31a5b7befb3da9325bc6df1c7b89905b40"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bercly0b/rtg/releases/download/v0.1.20/rtg-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "71832c8bf6639213eace8dbe572abb04a887e48b2e788790a8faa923a1a9c66b"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bercly0b/rtg/releases/download/v0.1.20/rtg-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "74da268bc3b466433d132bf4ac49ac60aa5e0f594e8f6542e766d658c7fef527"
    end
  end
  license "MIT"

  BINARY_ALIASES = {
    "aarch64-apple-darwin":      {},
    "aarch64-unknown-linux-gnu": {},
    "x86_64-apple-darwin":       {},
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
