class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.23.0/onto-macos-arm64.tar.gz"
    sha256 "bcf97417d37447c879a346e478fe9e1bb8b4212662cf0030b18caa0dc7904b90"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.23.0/onto-linux-x86_64.tar.gz"
    sha256 "0515dd6bcf6bf0ab7456ae8c3b861a6b7c15cf32782c73be5d92b1d87d30d0ec"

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
