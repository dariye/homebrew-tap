class Precedent < Formula
  desc "Checks that rules, decisions, RFCs, code and tests agree."
  homepage "https://github.com/dariye/precedent"
  version "0.1.3"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dariye/precedent/releases/download/v0.1.3/precedent-aarch64-apple-darwin.tar.xz"
      sha256 "23340a08baa54fcde861d55d0d5e0739e1eb843e6ae777131bb1837b425dfb36"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dariye/precedent/releases/download/v0.1.3/precedent-x86_64-apple-darwin.tar.xz"
      sha256 "093b5759b7e4eb2cf1cf15dcc501aea73907b3aef385fb10e84eaf4fa49ba75f"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dariye/precedent/releases/download/v0.1.3/precedent-aarch64-unknown-linux-musl.tar.xz"
      sha256 "70c519a1ed5c1701638ca73ff9acb435783d52a6578f8c62a6fb3693aeb7950d"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dariye/precedent/releases/download/v0.1.3/precedent-x86_64-unknown-linux-musl.tar.xz"
      sha256 "b9d67f74a0283914210969371e6cfd0a861d0d895f1dc33721347c57ae31ef31"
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
