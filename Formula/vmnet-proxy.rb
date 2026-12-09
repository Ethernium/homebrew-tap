class VmnetProxy < Formula
  desc "Local HTTP/CONNECT proxy for Apple container vmnet with macOS VPN exit nodes"
  homepage "https://github.com/Ethernium/homebrew-tap"
  url "https://github.com/Ethernium/homebrew-tap/releases/download/vmnet-proxy-v0.1.0/vmnet-proxy-0.1.0-darwin-arm64.tar.gz"
  version "0.1.0"
  sha256 "e2541851b6cadc3ece4c564733490454b41e641581cf42792d144ce60cf3160e"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "vmnet-proxy"
  end

  service do
    run [opt_bin/"vmnet-proxy", "--port", "8888"]
    keep_alive true
    log_path var/"log/vmnet-proxy.log"
    error_log_path var/"log/vmnet-proxy.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vmnet-proxy --version")
  end
end
