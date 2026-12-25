class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.18.0/onto-macos-arm64.tar.gz"
    sha256 "dbc69e2a54ceb9865cf37fa82572fff3d8485af49d262c3ce4ae83daba17b593"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.18.0/onto-linux-x86_64.tar.gz"
    sha256 "26b09f9230f3d9c2af5cb2cdc14cf6bcfd4c6b2d178b8041f131d84e38127bc2"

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
