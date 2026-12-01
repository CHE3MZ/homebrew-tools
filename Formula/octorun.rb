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
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.4/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "176aa6c5303fabb8af0c32416670190f83156729b3e08145894640626b250fb9"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.4/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "5aaf1e78e102a64310d6ff124c53330cff0c61ed124ab3446c41875e26aee806"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.4/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0bac28a57d38f522b7b53c2d0769dc8dccadcb50b5492b29ffcf9d22a7831cb5"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.4/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d050f4c377687f2c1196f4a59637b86223ec37b92e77b5d2657a34c22e12289e"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
