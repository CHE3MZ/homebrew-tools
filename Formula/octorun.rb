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
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.1.1/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "543df2c0aa16eba3bda2aaea15cb0854b445f60695bcb6ada00960531002a5b3"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.1.1/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "6620fed52333ca9ccb6145951093fec630158e973145259258eacf0d99fc7098"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.1.1/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dc385af7f81facf368e904c6ba840f8f2383d43943d75882981eaf48ee7b3d71"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.1.1/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c8a0fba6d84f9ebc148d9067512db88cddcddd7f0674d06f93a2631786e30dc8"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
