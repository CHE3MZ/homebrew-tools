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
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.2/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "9cd63576d0975d48e095d962d28f87337ba378909d186be58b3cea67a1e3c29e"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.2/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "c58a80468dabb0a9d2bb395b76173554284a62305b4e66a272609554356e61b7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.2/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "74c73e94bd489deb9bbcfa7e911cc37b9d2048c42ee19b23a23fa703550b4c50"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.6.2/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "281f6cc4152d8664a57d1808373c05ecc2daba93599c9958f12135dad3357dc4"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
