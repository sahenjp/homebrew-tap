# Homebrew formula template for mekiki.
# The release workflow renders this file into Formula/mekiki.rb,
# substituting the release version (without the leading "v") and the
# per-target archive checksums taken from the release SHA256SUMS.txt
# into the version and sha256 placeholders below.
class Mekiki < Formula
  desc "Read-only supply-chain gate for choosing and verifying open-source packages"
  homepage "https://github.com/sahenjp/mekiki"
  version "2026.12.10"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sahenjp/mekiki/releases/download/v#{version}/mekiki-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "5a9608e05c9ffbbd31c09dbe80ad37c5302dd348093d56857ea459cf1cd20ead"
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/sahenjp/mekiki/releases/download/v#{version}/mekiki-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2a3ba6863264366a5a442f2a1bcb2a79da070d06c5531a06aac87c217b1e5afa"
    else
      url "https://github.com/sahenjp/mekiki/releases/download/v#{version}/mekiki-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c43cc8815cbcbe3c07c745aa366716f7d5f480df591cf53220d50cba40cba560"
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
