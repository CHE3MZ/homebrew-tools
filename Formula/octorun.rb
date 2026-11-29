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
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.0/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "542b7d76b16f750e76c6779e37b78d582d3b2e47a3342bc6785c4f7dbb6b1a44"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.0/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "63ee027c6b8a58e1667cd75f57ea8ec3c646105fc845f4185a188e0871b3de2e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.0/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "27353919441c879155d5fa2e28006e6009d3bc60fdc4b814ef81d87048f02e37"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.0/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4c5788c53420d8485416d469a856164afd49cb3370a13345f496919b5596f19d"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
