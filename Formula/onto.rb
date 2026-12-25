class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.22.0/onto-macos-arm64.tar.gz"
    sha256 "dec5fd49f40c2872a0fcdb9c070ead6fa5ef3087662f3bece9da30bd00ecde68"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.22.0/onto-linux-x86_64.tar.gz"
    sha256 "a631c7b96d815d6be0da27777a6e6edbd9a71946a02098860a1272d5f3c28f6f"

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
