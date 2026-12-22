class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.17.0/onto-macos-arm64.tar.gz"
    sha256 "d38945785dad81ce74735ed446a9c44283c824cfaa1e06a3005d7df70683b0ba"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.17.0/onto-linux-x86_64.tar.gz"
    sha256 "1816499a31627d910f925ff015e6c1a5edbfc8f64de8cb588b74d7880f6b0136"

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
