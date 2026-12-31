class Precedent < Formula
  desc "Checks that rules, decisions, RFCs, code and tests agree."
  homepage "https://github.com/dariye/precedent"
  version "0.3.1"
  if OS.mac?
    if Hardware::CPU.arm?
      url "https://github.com/dariye/precedent/releases/download/v0.3.1/precedent-aarch64-apple-darwin.tar.xz"
      sha256 "cf532d8cdbc88efa20a8fa0ccef444c547241b20f49f2cbcfdeb9c6a905a7614"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dariye/precedent/releases/download/v0.3.1/precedent-x86_64-apple-darwin.tar.xz"
      sha256 "c8851b65fd8ebb4e8c21dec167393b6486765cd48d87fa933df8291525db34d0"
    end
  end
  if OS.linux?
    if Hardware::CPU.arm?
      url "https://github.com/dariye/precedent/releases/download/v0.3.1/precedent-aarch64-unknown-linux-musl.tar.xz"
      sha256 "a3fb02e209b84777cdac2b40d15689098ee1457aa63e81bfdf90ecec491dd57f"
    end
    if Hardware::CPU.intel?
      url "https://github.com/dariye/precedent/releases/download/v0.3.1/precedent-x86_64-unknown-linux-musl.tar.xz"
      sha256 "880b1c70d137fa45f7b717751610da8e596a4e46d3127cb82e5d13c08526d753"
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
