class Bleed < Formula
  desc "Read-only system monitor for the terminal"
  homepage "https://github.com/chpecson/homebrew-blood"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.4.0/bleed-0.4.0-macos-arm64.tar.gz"
      sha256 "0c1557dd5812a18255c856ce44645f89587cacbb00c24c625809159bddcd278c"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.4.0/bleed-0.4.0-linux-x64.tar.gz"
      sha256 "81984db10ba8aa8198a9d3fd52bc40f89ab83e805ad533c560347c73927fb8fe"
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
