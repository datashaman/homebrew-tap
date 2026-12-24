class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.12.0/onto-macos-arm64.tar.gz"
    sha256 "9a0d168b904c98b7fbbefd431e3a7ba3c94ede42737c31c71287a32c230d619b"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.12.0/onto-linux-x86_64.tar.gz"
    sha256 "fc3127e2a49f36d8c9fcb06918ceda36b7edc4a6d1ad3ce35ec726e885b3f58c"

    depends_on arch: :x86_64
  end

  def install
    bin.install "onto"
  end

  test do
    output = shell_output("#{bin}/onto demo")
    assert_match "Hidden by policy", output
    assert_match "1 edit, 120000 → 125000", output
  end
end
