class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.37.0/onto-macos-arm64.tar.gz"
    sha256 "7347a5b7f8a02c3cc8f9d533ef36a5d200a18a5b61482256e0d46f654e0d909a"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.37.0/onto-linux-x86_64.tar.gz"
    sha256 "289e1442806d46d0e56b8b917f2b4bd7570db807631599f8057bffac0b9aaebd"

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
