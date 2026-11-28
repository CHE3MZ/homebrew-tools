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
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.3.0/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "60d8029f9362f7a49d49d9c7b8ed5e5c58d5d896ae0cd50385098c30abd14f08"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.3.0/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "2cc41ffb6fd4c195c2f1fd703a3b5021f8617efdedd2c04c99fc81911971c52b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.3.0/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "46b2690006a538a9adb87ca4627eab2c994a53ad2f150727fb44a5ed365340ef"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.3.0/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bfa1c6c96f060f006a2b9e869c76221d693f72027e07ddc0675d5373985c2974"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
