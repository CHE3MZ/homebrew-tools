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
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.4.1/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "e621c44dd1f42bfcffec25ef1ab93302e3250b2ecf274448ced3451a0d299c0c"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.4.1/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "fb54974f7a9ee19ac7f36e0dca1cf03a8b6f5f88528ec8bae28c732b7af8710c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.4.1/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4afc822b38a6f5a2178ee3dc18a906cb66beefb57aa0edd61564502dab18952e"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.4.1/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dfab087db2d81d40ccccc08f06fd4f8bb217ca63715347e4fd69c7a8e04ef739"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
