class Bleed < Formula
  desc "Read-only system monitor for the terminal"
  homepage "https://github.com/chpecson/homebrew-blood"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.7.0/bleed-0.7.0-macos-arm64.tar.gz"
      sha256 "a1895420719ae34068f3d7029b53b3d78b3b2258864a5f0a18487d799d797708"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.7.0/bleed-0.7.0-linux-x64.tar.gz"
      sha256 "0d1c67cc8398a49c30a5c44e90fe953a11144385afc32c6f958ac0242149c469"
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
