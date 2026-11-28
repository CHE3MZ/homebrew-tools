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
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.3.1/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "133c434f449f04117abf1f72ef2caf4962b384701846db08ec6d75f6b682fbd1"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.3.1/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "b4e09d2744606f2352b892aadd1b53ef95d894678a975bc539089bec6bea1c25"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.3.1/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e2b03b43653ad8899175f6089ed3b844e224988c513b3a4d3ed21af7555a3de3"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.3.1/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d0e7a03f85284aec7ce22589668109ae45852f5b173c31ee5be25e6e045271b4"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
