class Precedent < Formula
  desc "Checks that rules, decisions, RFCs, code and tests agree."
  homepage "https://github.com/dariye/precedent"
  version "0.3.0"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dariye/precedent/releases/download/v0.3.0/precedent-aarch64-apple-darwin.tar.xz"
      sha256 "730bfb3cf4da5b01c4da10ba1c9fc0d6520ff643143e109f1d77b2db85362df6"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dariye/precedent/releases/download/v0.3.0/precedent-x86_64-apple-darwin.tar.xz"
      sha256 "700be2df1ea6415bc2b749a37b92478196b879a0376c4f75185e8f1f2cd43b2c"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dariye/precedent/releases/download/v0.3.0/precedent-aarch64-unknown-linux-musl.tar.xz"
      sha256 "d3a4e8d6c3baf4af35818655cc694dd7dbef094c0294dc7f98e80515b2214efa"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dariye/precedent/releases/download/v0.3.0/precedent-x86_64-unknown-linux-musl.tar.xz"
      sha256 "864590a90f00785dda0323f2acf1df5c3357a0e0a28aaa3f5121fd74212fcee7"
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
