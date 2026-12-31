class Chaperone < Formula
  desc "Fail-closed policy gate and receipt log for MCP servers and agent tools"
  homepage "https://github.com/rodriveracom/chaperone"
  url "https://github.com/rodriveracom/chaperone/releases/download/v0.0.4/chaperone-0.0.4.tar.gz"
  sha256 "ffb45d60e835de5f9fde7b02d2a40082abbcc3a8c4a5f7fe00b38e3762d25bec"
  license "MIT"

  depends_on "rust" => :build

  def install
    system "cargo", "install", *std_cargo_args(path: "crates/chaperone-cli")
  end

  test do
    assert_match "chaperone #{version}", shell_output("#{bin}/chaperone --version")
  end
end
