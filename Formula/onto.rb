class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.14.0/onto-macos-arm64.tar.gz"
    sha256 "eb5efb1d88a941e83970ba3665fdb534b5426c91802d8d69988100abc49360ce"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.14.0/onto-linux-x86_64.tar.gz"
    sha256 "cf3b67b1ebc815017ff059c9c04293aa4d7d901efa235ab1a3f52b83f769cd38"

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
