class Cui < Formula
  desc "Lightweight fzf-based TUI for Apple's container CLI"
  homepage "https://github.com/Ethernium/homebrew-tap"
  url "https://github.com/Ethernium/homebrew-tap/releases/download/cui-v0.1.0/cui-0.1.0-darwin-arm64.tar.gz"
  version "0.1.0"
  sha256 "d4982f9bd50960c8a5ea6eb0859002d0f3d90692019ac0f51e5161c0ce82d488"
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
