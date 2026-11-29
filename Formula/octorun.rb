class Octorun < Formula
  desc "Create disposable self-hosted GitHub Actions runners"
  homepage "https://github.com/CHE3MZ/octorun"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.1/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "382fea6052eac13bd122b2a9ef8b5136eda90c5d0796b8cd2f426823a3eddd7b"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.1/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "3a91060350bb1bc68b3f9409e5786e3b8c9c790dbccfec090c02792123fc43d3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.1/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dd6bc3a81da99c98f8f6aa37178b6552f743a2e20f0ee45fc5d267c87c536a9f"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.1/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a1502645e16959b0960c63de83dc3c87ea436a2ad3bd8524aecc4b8ad05d0736"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
