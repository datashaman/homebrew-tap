class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.1.0/onto-macos-arm64.tar.gz"
    sha256 "ae7d1c692059afd3009e1460f62daa2c9b7848e73d0a99b8a510c877f279af6d"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.1.0/onto-linux-x86_64.tar.gz"
    sha256 "96c1d60115b58f5f2923f38c1f34908279fda1be48d2d5c86ff1f44f8ffde6a7"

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
