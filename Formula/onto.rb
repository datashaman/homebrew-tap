class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.2.0/onto-macos-arm64.tar.gz"
    sha256 "b17118906e70e2004139fcd9181bcc572d1e812fc13a6f3cbee41d4aaee50910"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.2.0/onto-linux-x86_64.tar.gz"
    sha256 "85f0f663aee14b538fad7928c837f6b967aae3487d0cf2a5daff3071b5d4c096"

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
