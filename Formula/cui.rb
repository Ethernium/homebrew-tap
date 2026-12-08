class Cui < Formula
  desc "Lightweight fzf-based TUI for Apple's container CLI"
  homepage "https://github.com/Ethernium/homebrew-tap"
  url "https://github.com/Ethernium/homebrew-tap/releases/download/cui-v0.1.1/cui-0.1.1-darwin-arm64.tar.gz"
  version "0.1.1"
  sha256 "7d0b02f6e6b4307b19e0ff827d12fb68344bd084e57deaad2ced5d7734feaf9f"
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
