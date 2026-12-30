class Bleed < Formula
  desc "Read-only system monitor for the terminal"
  homepage "https://github.com/chpecson/homebrew-blood"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.10.1/bleed-0.10.1-macos-arm64.tar.gz"
      sha256 "1e1f7013fb985348be2f760cff89404093913b1a3d9bd71c4e137fb408c527db"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.10.1/bleed-0.10.1-linux-x64.tar.gz"
      sha256 "622d2bae4f06997e2da625e29dc5d1c9acf56b06cc6904f06997c60accc8ba54"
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
