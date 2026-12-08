class Cui < Formula
  desc "Lightweight fzf-based TUI for Apple's container CLI"
  homepage "https://github.com/Ethernium/homebrew-tap"
  url "https://github.com/Ethernium/homebrew-tap/releases/download/cui-v0.1.0/cui-0.1.0-darwin-arm64.tar.gz"
  version "0.1.0"
  sha256 "f6eefde1a714721d99254446d8728c5dc32be971464284c3bc895407ad1a7fab"
  license "MIT"

  depends_on :macos
  depends_on arch: :arm64
  depends_on "fzf"

  def install
    bin.install "cui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cui --version")
  end
end
