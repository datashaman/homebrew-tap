class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.45.0/onto-macos-arm64.tar.gz"
    sha256 "1504f475c71ecc30eed3d68bd4182b896506d308c7a749ad534b81bc60d53327"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.45.0/onto-linux-x86_64.tar.gz"
    sha256 "0a7b7afa46f9164d554db16bff2c9f7eadd965f5ff54b4ba554af5d2ef09e45c"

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
