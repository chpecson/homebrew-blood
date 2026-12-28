class Bleed < Formula
  desc "Read-only system monitor for the terminal"
  homepage "https://github.com/chpecson/homebrew-blood"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.8.0/bleed-0.8.0-macos-arm64.tar.gz"
      sha256 "4e584c175a506b91ddb48803d7700c496342bf658d7c9625930c464083695ea0"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.8.0/bleed-0.8.0-linux-x64.tar.gz"
      sha256 "da17a36f0081a4e9bac12f019740b9ba8ac7d7c440c358979039b704f9ee277e"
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
