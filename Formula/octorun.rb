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
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.5.1/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "de368b6d24a7a7c8c7c1a8c89bfcc57fd6c133ea044bec984956e89ea90a885d"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.5.1/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "71be266c148a7b9bed9406400b9661dcd55b8aa4b8131ee2debec0b752dc3bce"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.5.1/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b7b9eeb52dcb4a76b126bbffff20b5e556d5e992626a5bf1b6900e033dcf498d"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.5.1/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aba3264cf10b0ed4ec0f66206e0fc0b7a67e19bea2777df91de172aebe464d6b"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
