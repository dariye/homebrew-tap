class Precedent < Formula
  desc "Checks that rules, decisions, RFCs, code and tests agree."
  homepage "https://github.com/dariye/precedent"
  version "0.1.5"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dariye/precedent/releases/download/v0.1.5/precedent-aarch64-apple-darwin.tar.xz"
      sha256 "a1e27486413a1786e6e2c9dafa042266a45a7a95c7fe0e5d303aa437516b9ded"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dariye/precedent/releases/download/v0.1.5/precedent-x86_64-apple-darwin.tar.xz"
      sha256 "0f6b836b4623f2b5d6e18354fb0a6f1caa1ca31536034c913b3e4bac1a865341"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dariye/precedent/releases/download/v0.1.5/precedent-aarch64-unknown-linux-musl.tar.xz"
      sha256 "d6ed787f2a7c2caf27b620e057efd926f0fbcdda49f2cddaf1b8d4e5c1959264"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dariye/precedent/releases/download/v0.1.5/precedent-x86_64-unknown-linux-musl.tar.xz"
      sha256 "9c73b23b655d0c186ea1417e3610e4e8fdb5499b1d425e0b758e00fb689c95d8"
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
