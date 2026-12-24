class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.9.0/onto-macos-arm64.tar.gz"
    sha256 "9ce93fdaebadebb7843cef0e4a70ecdb486c47aa8ea6d6687123be04e11d502d"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.9.0/onto-linux-x86_64.tar.gz"
    sha256 "f5fa9b48bb71ecc4020dd5278535b433749d08d03591e23c8e13fac9e068445b"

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
