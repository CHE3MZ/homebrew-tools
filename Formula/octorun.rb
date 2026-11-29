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
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.5.0/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "20707e16f417aaf83d6a22acb529b40642940b3b8284f930525855b256d5a0da"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.5.0/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "b24789700e87f12db62c3c6f4a182c93499a1ee2b7ee6a3ddbc260cbf47152f4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.5.0/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "82d2dec026d773ff25ed85314723acf2f022abc577ac73e71033ce4c680ea7be"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.5.0/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "97f8719e05236230c0e3d73933b5c7880c90d247e656a17552e964b998e2e472"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
