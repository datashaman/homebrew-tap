class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.12.0/onto-macos-arm64.tar.gz"
    sha256 "9b0a19237269e1b5a0b72642f68c2d818df52f39836eb4f608cdf699f3a3dc25"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.12.0/onto-linux-x86_64.tar.gz"
    sha256 "bc888f6057fabd58e260bc5d4ab8bbea8a6963f53e0e31baaeefc3188f297f0a"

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
