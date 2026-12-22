class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.19.0/onto-macos-arm64.tar.gz"
    sha256 "31cabf644b2dfd00eda93beb28ffaabdc8f9aa082d1a355545c66b09b6026f50"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.19.0/onto-linux-x86_64.tar.gz"
    sha256 "7ff3aafaf1e0c63bc91849a5cc2167800ce0bec3cc47255404da1452a10369e9"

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
