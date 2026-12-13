class Rtg < Formula
  desc "RTG — a fast Telegram TUI client for the terminal, written in Rust"
  homepage "https://rozov1.xyz/projects/rtg/"
  version "0.1.22"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/bercly0b/rtg/releases/download/v0.1.22/rtg-tui-aarch64-apple-darwin.tar.xz"
      sha256 "7264fb4f2acb0201059672b30f9e4c92ea0c6e84ab3df21625c6df11d133dfdb"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bercly0b/rtg/releases/download/v0.1.22/rtg-tui-x86_64-apple-darwin.tar.xz"
      sha256 "5a896fb8e614200ee83b57e2480a7208e652225344e1e9e612f19033ba6d6470"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/bercly0b/rtg/releases/download/v0.1.22/rtg-tui-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a5e97e9004ac40f886a368ad4849b4f148b8087914659833369f1dbb780c4428"
    end
    if Hardware::CPU.intel?
      url "https://github.com/bercly0b/rtg/releases/download/v0.1.22/rtg-tui-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "3aa7ae38055d4bc85427251c871cb74ec68b4790c601ec0cc97fc7798cfdb2f4"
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
