class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.23.0/onto-macos-arm64.tar.gz"
    sha256 "fd9f9a9e1460ef0473b29c15ecd9018fbf6d8f9fd29fe459c5b1d410d394184a"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.23.0/onto-linux-x86_64.tar.gz"
    sha256 "b542d04be20b9628aab7452e2032e79697ae0fe05b69a22db9a5a26405e4db21"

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
