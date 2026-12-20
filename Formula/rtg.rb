class Rtg < Formula
  desc "RTG — a fast Telegram TUI client for the terminal, written in Rust"
  homepage "https://rozov1.xyz/projects/rtg/"
  version "0.2.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bercly0b/rtg/releases/download/v0.2.0/rtg-tui-aarch64-apple-darwin.tar.xz"
      sha256 "1ba9e66612393078eefd647ce429e7e07776a31b0ff0c124e20b18bfca9d8395"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bercly0b/rtg/releases/download/v0.2.0/rtg-tui-x86_64-apple-darwin.tar.xz"
      sha256 "d157fd11d64891f0dfd19165a468f22e7a33d74aa119797055f14ee3e59c2fe8"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bercly0b/rtg/releases/download/v0.2.0/rtg-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "e6b988a1a00aa32b6e1900704c9b2632b9629482f065e04704f147f97d00edea"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bercly0b/rtg/releases/download/v0.2.0/rtg-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "eb481ab09a12a2a930d445b3999aab546e7f920fb6f3f407753911ede816d8ee"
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
