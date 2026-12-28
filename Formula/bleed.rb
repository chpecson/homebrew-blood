class Bleed < Formula
  desc "Read-only system monitor for the terminal"
  homepage "https://github.com/chpecson/homebrew-blood"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.9.1/bleed-0.9.1-macos-arm64.tar.gz"
      sha256 "5a48d23ec8c9b46234a6bc2753bf79482f8ed83978b5e2e02b9ef9c0e65f767e"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.9.1/bleed-0.9.1-linux-x64.tar.gz"
      sha256 "802206049aaf185fa51afc256da4e8f99b43ef46a6fb68b042c6709f6bb1c217"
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
