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
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.1.0/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "370303c0d296d53ee87fd0232cea1ff56da2e05fb76fef43dc985cd7783f016a"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.1.0/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "bd0e4dcfa4fc2b07ed4742c95b073b1b338eb0b8473acb1cd8ac6feca3fa50f3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.1.0/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8764c92c83015eab715bb77c6a7c3d84d3890d69a224b514fa425bd7f5db296e"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.1.0/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b767e7f33e03e9c83272eb7f50e70b80732ac9815157357ec2ff26bd8fd04f86"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
