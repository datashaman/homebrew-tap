class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.27.0/onto-macos-arm64.tar.gz"
    sha256 "28704b0c8541fb47fd1e157b848063175281829774f00ead49bb3ef8ce915504"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.27.0/onto-linux-x86_64.tar.gz"
    sha256 "f174cb9d06bc650dcbe479d3e5a7fe948949edb71e63889055eff318458717dc"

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
