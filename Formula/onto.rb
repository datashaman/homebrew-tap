class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.10.1/onto-macos-arm64.tar.gz"
    sha256 "29fd274368a34d1d4fe89ca5bf35ba9678928866a946b19cad00bfe17c30715c"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.10.1/onto-linux-x86_64.tar.gz"
    sha256 "1fcfe163c8599779c282590beb201ab5f9bd713e3da9e8e5a98b0488c5481ee5"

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
