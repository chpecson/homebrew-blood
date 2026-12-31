class Bleed < Formula
  desc "Read-only system monitor for the terminal"
  homepage "https://github.com/chpecson/homebrew-blood"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.11.0/bleed-0.11.0-macos-arm64.tar.gz"
      sha256 "1d12a79bb84719c578497c9e6cd99dbeba760f719fafc711d0ee0de18340e190"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.11.0/bleed-0.11.0-linux-x64.tar.gz"
      sha256 "0fbb87b1b934ece2c6244cd224b41320408ef8e3f988e1e8d253b53de6bae044"
    end
  end

  def install
    bin.install "bleed"
    prefix.install "LICENSES"
  end

  test do
    # Without a terminal, bleed says so and stops.
    assert_match "not a terminal", shell_output("#{bin}/bleed < /dev/null 2>&1", 1)
  end
end
