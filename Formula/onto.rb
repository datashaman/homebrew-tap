class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.9.0/onto-macos-arm64.tar.gz"
    sha256 "328dac7dce94a3d78b36a34ad67b0b277c513cc760845011e74d27aa50353219"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.9.0/onto-linux-x86_64.tar.gz"
    sha256 "a3de73faf67357a63dfe0a21834a9c9044dfd51114913200aef5b88d467159dc"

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
