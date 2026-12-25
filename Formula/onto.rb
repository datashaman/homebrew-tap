class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.19.0/onto-macos-arm64.tar.gz"
    sha256 "e7ba19a0fcb4ce5fd9f22949d7b60ab2f068fdced9d7aa4e84c73b87aff91b28"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.19.0/onto-linux-x86_64.tar.gz"
    sha256 "6935166159fb690dcdad3a70308387309ac1da2d7d4b03cee9e7ca96e047ea3a"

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
