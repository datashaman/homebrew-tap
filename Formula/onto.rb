class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.25.0/onto-macos-arm64.tar.gz"
    sha256 "d4baa763a604f70e2d255e86228d9d74ce4a32d9badc951c43453f2bab2aade4"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.25.0/onto-linux-x86_64.tar.gz"
    sha256 "88352e796086f97fe1d505134590cc3e58672db81111f1d8f7caa8308d926cc0"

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
