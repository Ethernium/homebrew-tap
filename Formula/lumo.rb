class Lumo < Formula
  desc "Proton's AI coding CLI"
  homepage "https://lumo.proton.me/"
  url "https://lumo.protondownload.com/code/0.6.1/lumo-aarch64-apple-darwin.tar.gz"
  sha256 "52420fcca61200d2756c4fef8d6280b0975253d3b849385e5e73d08d9ae1f816"

  livecheck do
    url "https://lumo.protondownload.com/code/latest/install.sh"
    regex(/RELEASE="(\d+(?:\.\d+)+)"/i)
  end

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "lumo"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lumo --version")
  end
end
