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
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.4.0/octorun-aarch64-apple-darwin.tar.gz"
      sha256 "04f9517a70747ced76c69c2e9f1fe89b0f58a1c907c1b4aa5a8ae50b4faac489"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.4.0/octorun-x86_64-apple-darwin.tar.gz"
      sha256 "a33ca98714d657041dd638797ec88651d7996f32fd480b684f9831af981217c7"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.4.0/octorun-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8951eda3cb12dc720e4efbc0fa79f49d948d4a11fd4a2410e36c9788f3c000f4"
    else
      url "https://github.com/CHE3MZ/octorun/releases/download/v1.4.0/octorun-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5632b3e8f611dd735411c5253d021975b405054ca48f505bcd65b6f38f5eb36d"
    end
  end

  def install
    bin.install "octorun"
  end

  test do
    system bin/"octorun", "--version"
  end
end
