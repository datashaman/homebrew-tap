class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.4.0/onto-macos-arm64.tar.gz"
    sha256 "fd707d80651b258e7889dce8beca614747d859ead89a0e53da2e86060d3ee910"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.4.0/onto-linux-x86_64.tar.gz"
    sha256 "768233d11686171b4781211405397a33584776cb7bd606ef409542f29d31ff6d"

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
