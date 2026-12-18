# Homebrew formula template for mekiki.
# The release workflow renders this file into Formula/mekiki.rb,
# substituting the release version (without the leading "v") and the
# per-target archive checksums taken from the release SHA256SUMS.txt
# into the version and sha256 placeholders below.
class Mekiki < Formula
  desc "Read-only supply-chain gate for choosing and verifying open-source packages"
  homepage "https://github.com/sahenjp/mekiki"
  version "2026.12.8"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sahenjp/mekiki/releases/download/v#{version}/mekiki-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "025ed5b9566abce3e569e4719ab6e169409ab91892a006e281de6113ee7b8505"
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/sahenjp/mekiki/releases/download/v#{version}/mekiki-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2fd2bff3c672d0e73e1229b33871cd0b3df3a1d07f6e5f89fffec3b053cf4922"
    else
      url "https://github.com/sahenjp/mekiki/releases/download/v#{version}/mekiki-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be412c9adafd9741e780c05b01094e3ef00717110ad58d2602b5aee3e436efa3"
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
