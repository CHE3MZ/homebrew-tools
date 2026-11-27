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
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.0.0/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "4268094cb52e1bd9bf9394f1f21a828bc3e757135befe48093e966f57bebc913"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.0.0/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "992b5288f816d4db876752d6140e48e167ed6bea5f41c9574e9685fe827b07b3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.0.0/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "08a9f3773508e0c11c0b2f22f49879aba33a09d8a3c043d05d7bfa9d5465c4bd"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.0.0/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd616237eaecad27e95dfd59acb807df6b2effa42fd154f83a1161b654faacff"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
