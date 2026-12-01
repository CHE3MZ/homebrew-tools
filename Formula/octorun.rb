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
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.3/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "2590e91eb7d23f7bcd8fcd346c461f9a6acc22d29f229f8a9778e98822a4256c"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.3/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "b18e81083d136db7773d12ddc3b322c6bdbe5a5e2076a11de910252bea11c1d4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.3/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d67e5f371d7c099953a1f18ed19e2ced5d14dad28773571a8279436ec557e606"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.3/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d67f596f9cda87767a6246213dfb023a11bc3622273b141806bb91fa7858728"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
