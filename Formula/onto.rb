class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.22.0/onto-macos-arm64.tar.gz"
    sha256 "2a485f2ae6995850ed7dedbb4d6032365f6c8a6ad530786fd4b8edb9cae0ad76"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.22.0/onto-linux-x86_64.tar.gz"
    sha256 "f9fcf480f6568f85af221b5d5504dfd924b865ca0e87b900086c317c2dece5c4"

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
