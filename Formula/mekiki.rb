# Homebrew formula template for mekiki.
# The release workflow renders this file into Formula/mekiki.rb,
# substituting the release version (without the leading "v") and the
# per-target archive checksums taken from the release SHA256SUMS.txt
# into the version and sha256 placeholders below.
class Mekiki < Formula
  desc "Read-only supply-chain gate for choosing and verifying open-source packages"
  homepage "https://github.com/sahenjp/mekiki"
  version "2026.12.9"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sahenjp/mekiki/releases/download/v#{version}/mekiki-v#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "56686eab53519e961343227efd76957850d8e5620e987054c0dce58ce1ad8adf"
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/sahenjp/mekiki/releases/download/v#{version}/mekiki-v#{version}-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f0867a6486e9939361d341b7b4eec1c0a7d51bf1e6e01dc91c571bb7c8bb6f6a"
    else
      url "https://github.com/sahenjp/mekiki/releases/download/v#{version}/mekiki-v#{version}-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7518b297834ebfe88206bbeccd442c54a9d869b2a441e7520b84c0651fe934ef"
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
