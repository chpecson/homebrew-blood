class Bleed < Formula
  desc "Read-only system monitor for the terminal"
  homepage "https://github.com/chpecson/homebrew-blood"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.10.0/bleed-0.10.0-macos-arm64.tar.gz"
      sha256 "8b7bdf7b90dab0b2d64f055ec0ab520350989095b3950ca49661400ad80bbae3"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/chpecson/homebrew-blood/releases/download/v0.10.0/bleed-0.10.0-linux-x64.tar.gz"
      sha256 "3db5fdd6027dc6a3478d84de48ca28cb56e656c83f933a1251cc8c458d85a5a2"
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
