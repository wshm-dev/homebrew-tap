class Wshm < Formula
  desc "AI-powered GitHub agent — triage, PR analysis, merge queue"
  homepage "https://wshm.dev"
  version "0.31.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/wshm-dev/wshm/releases/download/v0.31.8/wshm-aarch64-apple-darwin.tar.gz"
      sha256 "3a3e763a92fb820cbc8711cb1e6acfffd132c1b363b5612104e6e13582c0cfa0"
    end
    on_intel do
      url "https://github.com/wshm-dev/wshm/releases/download/v0.31.8/wshm-x86_64-apple-darwin.tar.gz"
      sha256 "2b023acb73683a5566a652f8f01920b1516bef4f0b3b5527550dcee939cd3cdf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/wshm-dev/wshm/releases/download/v0.31.8/wshm-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "578ed18a47b3269da3543dad8a27b4a73bbfe76103d11c6b471bdb31ffc13453"
    end
    on_arm do
      url "https://github.com/wshm-dev/wshm/releases/download/v0.31.8/wshm-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7473b7f8146ec225866ca51dcf680a1d9da350a88ab79806e2b58cb863ce7d2e"
    end
  end

  def install
    bin.install "wshm"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wshm --version")
  end
end
