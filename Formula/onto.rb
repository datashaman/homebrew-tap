class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.44.0/onto-macos-arm64.tar.gz"
    sha256 "95d60a5c1ad6d8b5a9447b40e22c819c4c219a37bdc3dbb8d3f1531961ce89fd"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.44.0/onto-linux-x86_64.tar.gz"
    sha256 "5e6a4720f73998b490eb53d3ca741e321a258c8f5638a8b7cac9bb2b267e6bfc"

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
