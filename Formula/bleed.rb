class Bleed < Formula
  desc "Read-only system monitor for the terminal"
  homepage "https://github.com/chpecson/homebrew-blood"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.6.0/bleed-0.6.0-macos-arm64.tar.gz"
      sha256 "a73e6066fb8beb97d8dfc8aeea8e7f21bc534d2f8e9ee583ee4eb773a70b5327"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.6.0/bleed-0.6.0-linux-x64.tar.gz"
      sha256 "97bc1a8357621d8fa4bc19811b960b5ce334e9745153f1f53d0ccc8439052acc"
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
