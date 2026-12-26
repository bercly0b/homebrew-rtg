class Rtg < Formula
  desc "RTG — a fast, cross-platform Telegram TUI client in Rust, with a CLI for AI agents"
  homepage "https://rozov1.xyz/projects/rtg/"
  version "0.4.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bercly0b/rtg/releases/download/v0.4.0/rtg-tui-aarch64-apple-darwin.tar.xz"
      sha256 "77cfbed9dc34b548e005d265a01045f63225dad8267e591e5d9ba597c1d7ff76"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bercly0b/rtg/releases/download/v0.4.0/rtg-tui-x86_64-apple-darwin.tar.xz"
      sha256 "5468aba23776603ff80f91e83944518f7d323326fd6deec39263c9066e604d0b"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bercly0b/rtg/releases/download/v0.4.0/rtg-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "da211a5dbc5ea6502cb763b45a3efd710472c0b1ca5539b026f2d9676d2744b7"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bercly0b/rtg/releases/download/v0.4.0/rtg-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "ed5269b3468c3bf11feb0396bb34248cb19dd4c9367e58e65e89984e49f9597d"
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
