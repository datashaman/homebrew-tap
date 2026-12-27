class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.47.0/onto-macos-arm64.tar.gz"
    sha256 "e7fbbedb01d1b04a9c151de27b59c3f9252beb7ce8da0289c0ba68d3d4bc71bb"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.47.0/onto-linux-x86_64.tar.gz"
    sha256 "249418d3319bd4fb8c074fff9d7ddbb7ce21124448816b9ba0a9d71fe13ce76f"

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
