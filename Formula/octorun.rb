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
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.3.2/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "cc4ad5f5024e12c24e2bf07f717f580b2675325ba750c0db8017df4cda628888"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.3.2/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "e63dc4759ed89fbac90fd81f7dc48b161526207762d6fc6d98f4ff10ad6a907a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.3.2/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "be527e1afe957981aebf40d9676c331a55ace9aff5ea7630bfc64da4937d7341"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.3.2/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e6fac419ca9a730a3c77599b916131e3d8be790db5c9bcbe6745670ef5997e6c"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
