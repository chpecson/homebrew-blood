class Bleed < Formula
  desc "Read-only system monitor for the terminal"
  homepage "https://github.com/chpecson/homebrew-blood"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.3.1/bleed-0.3.1-macos-arm64.tar.gz"
      sha256 "ed44eebc32ab075533a01e8a4435646899880725411f7ae93183eeaabb5d5828"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.3.1/bleed-0.3.1-linux-x64.tar.gz"
      sha256 "35c083992d6d4ffe848c512c327b13eaf17d10ad95cee4e1553cc9072d6c2f4f"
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
