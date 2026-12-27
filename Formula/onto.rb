class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.39.0/onto-macos-arm64.tar.gz"
    sha256 "a8f67faed11fc6a9a9fe0924c05b76322bf88338c7f020940e8f827791f25cb4"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.39.0/onto-linux-x86_64.tar.gz"
    sha256 "e2f4ed9dbef4cc4f44c5756dec9f40addb481b63bda37236a89da349c49376d4"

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
