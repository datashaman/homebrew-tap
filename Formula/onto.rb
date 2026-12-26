class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.32.0/onto-macos-arm64.tar.gz"
    sha256 "791bd3e0d82c96c106f00e6516dc40473d64a175f058f6717096896f0e379927"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.32.0/onto-linux-x86_64.tar.gz"
    sha256 "6b89ea782517143c781b341dcb561250872738d611aa85c3002a1cc2ed6a9b01"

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
