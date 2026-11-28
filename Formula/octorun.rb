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
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.2.0/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "b73150a147b43e29b6c8a96a75a0c881fbf500831cbc06ff89b0220b1c0183b4"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.2.0/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "8f76c128fa1c1758dbef3058bba3dce1e450729015b73958091bf2fd0ab83d9a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.2.0/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0556e5c777e4371d0658a3737460918b9e35a8f710bd9fe1da09e43ef03d75e2"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.2.0/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "37f0a951b5729a6375ef9535caa507d7bd367afc5beb93b279b36dbe12b807f5"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
