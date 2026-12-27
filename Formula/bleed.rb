class Bleed < Formula
  desc "Read-only system monitor for the terminal"
  homepage "https://github.com/chpecson/homebrew-bleed"
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia

    on_arm do
      url "https://github.com/chpecson/homebrew-bleed/releases/download/v0.2.0/bleed-0.2.0-macos-arm64.tar.gz"
      sha256 "3b916acd297ee0d43405291d649fcde8aeb778ff96a93674f60eb5f7670a4e16"
    end
  end

  on_linux do
    depends_on arch: :x86_64

    on_intel do
      url "https://github.com/chpecson/homebrew-bleed/releases/download/v0.2.0/bleed-0.2.0-linux-x64.tar.gz"
      sha256 "eeb7b45e5e08eea31d79834f7c5553035de29b8f4c611b43c2bf6511a13077c6"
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
