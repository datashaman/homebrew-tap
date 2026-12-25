class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.20.0/onto-macos-arm64.tar.gz"
    sha256 "6a0c407b00724b13b5a77a0c660572a12e8c6e9032a0e51c0e9c50e836852862"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.20.0/onto-linux-x86_64.tar.gz"
    sha256 "5752efccbf902eca2a2ce4d8a5f97b0646b0fc70c4bee3ad638a9964a836a4be"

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
