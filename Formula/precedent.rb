class Precedent < Formula
  desc "Checks that rules, decisions, RFCs, code and tests agree."
  homepage "https://github.com/dariye/precedent"
  version "0.1.2"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dariye/precedent/releases/download/v0.1.2/precedent-aarch64-apple-darwin.tar.xz"
      sha256 "9a30297f0b42a612d25f08907ac7aad1a900cbeb07084c185dd307a281f8c4ee"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dariye/precedent/releases/download/v0.1.2/precedent-x86_64-apple-darwin.tar.xz"
      sha256 "a3b14847a933a8f58f1a05f6a3e68484abc31fa86a4fe4d073fe3791363a6d47"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dariye/precedent/releases/download/v0.1.2/precedent-aarch64-unknown-linux-musl.tar.xz"
      sha256 "2655c24d3d98327e905de8a33b4f609d287eba1afdb18fd81b4c34ef0d5bbc12"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dariye/precedent/releases/download/v0.1.2/precedent-x86_64-unknown-linux-musl.tar.xz"
      sha256 "b79ef933688273784d92b90d95fc59eab0c37af084ec6b7d5f8bdb4209965676"
    end
  end
  license any_of: ["MIT", "Apache-2.0"]

  BINARY_ALIASES = {
    "aarch64-apple-darwin":               {},
    "aarch64-unknown-linux-gnu":          {},
    "aarch64-unknown-linux-musl-dynamic": {},
    "aarch64-unknown-linux-musl-static":  {},
    "x86_64-apple-darwin":                {},
    "x86_64-unknown-linux-gnu":           {},
    "x86_64-unknown-linux-musl-dynamic":  {},
    "x86_64-unknown-linux-musl-static":   {},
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
      bin.install "precedent"
    end
    if OS.mac? && Hardware::CPU.intel?
      bin.install "precedent"
    end
    if OS.linux? && Hardware::CPU.arm?
      bin.install "precedent"
    end
    if OS.linux? && Hardware::CPU.intel?
      bin.install "precedent"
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
