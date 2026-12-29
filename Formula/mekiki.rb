# Homebrew formula template for mekiki.
# The release workflow renders this file into Formula/mekiki.rb,
# substituting the release version (without the leading "v") and the
# per-target archive checksums taken from the release SHA256SUMS.txt
# into the version and sha256 placeholders below.
class Mekiki < Formula
  desc "Read-only supply-chain gate for choosing and verifying open-source packages"
  homepage "https://github.com/sahenjp/mekiki"
  version "2026.12.11"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sahenjp/mekiki/releases/download/v#{version}/mekiki-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "25ccee50242f7403cf7bd04665df55d409e35f66c32a6232ec9dea6bc785f601"
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/sahenjp/mekiki/releases/download/v#{version}/mekiki-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "617e9c41ff5e7410b0b1d6b797899ec4fda9f7f1918ab3cb00c09dfaa9f78ea5"
    else
      url "https://github.com/sahenjp/mekiki/releases/download/v#{version}/mekiki-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "01943dcc1a3579ff16437baf4e4086f4b74ce62d483c26742204e8a351a90d72"
    end
  end

  def install
    bin.install "mekiki"
    pkgshare.install "skills/mekiki"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mekiki --version")
  end
end
