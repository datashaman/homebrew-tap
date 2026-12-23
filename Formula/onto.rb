class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.25.0/onto-macos-arm64.tar.gz"
    sha256 "da3538b30d4a0dd297389c9a4c1574d7ba759023e97351081581b7178c2e8a0e"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.25.0/onto-linux-x86_64.tar.gz"
    sha256 "9a82d5ca6e2a8b5252c1b2e0f13ec0d64a945fe44e534156c444c175e5a6d2cd"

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
