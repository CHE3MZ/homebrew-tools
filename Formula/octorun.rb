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
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.7.0/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "1a9fbc49b845cb196a14284a26a63512a06b0cf0b22a8f90a1bc4149cafd9b43"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.7.0/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "b259ea81abeae85e4471ed622d9a2f2b5b1fad01302d1d7d430e2a47974f7d8a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.7.0/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "077696fa49ba8a59cd90c1dadb7d822b1691918f46ec7060e1b1b893dca8f4d2"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.7.0/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f678a56f31c7469ac911b8c02ea20c399f413a7ad6231533ef908794c324f101"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
