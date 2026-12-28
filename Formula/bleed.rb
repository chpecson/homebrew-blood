class Bleed < Formula
  desc "Read-only system monitor for the terminal"
  homepage "https://github.com/chpecson/homebrew-blood"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.9.0/bleed-0.9.0-macos-arm64.tar.gz"
      sha256 "0d0701e73682ff7f9badcba968718324c7ddd703e8bfb56bdced628bcfa41cf2"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.9.0/bleed-0.9.0-linux-x64.tar.gz"
      sha256 "45595f5cfacb7c9ff0b1147b742948ca065f8c0dececb96c29d6965c10ae1011"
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
