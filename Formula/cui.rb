class Cui < Formula
  desc "Lightweight fzf-based TUI for Apple's container CLI"
  homepage "https://github.com/Ethernium/homebrew-tap"
  url "https://github.com/Ethernium/homebrew-tap/releases/download/cui-v0.1.1/cui-0.1.1-darwin-arm64.tar.gz"
  version "0.1.1"
  sha256 "979cabd8925d06d41c134464dd2e5169b9b8d6d2f5d4384ac8309b51ac45cf4a"
  license "MIT"

  depends_on arch: :arm64
  depends_on "fzf"
  depends_on :macos

  def install
    bin.install "cui"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cui --version")
  end
end
