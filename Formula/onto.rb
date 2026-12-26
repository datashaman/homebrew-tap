class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.33.0/onto-macos-arm64.tar.gz"
    sha256 "b5db72f5d80e78a86429776382f83d8f9bb6742af3b2e1251afc0d6e26c8363f"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.33.0/onto-linux-x86_64.tar.gz"
    sha256 "2187001ba75d23d3ae96118d70e8e4ec70ff63a9966baed57d3e1f2dc563764b"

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
