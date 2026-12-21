class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.7.0/onto-macos-arm64.tar.gz"
    sha256 "3471d3cba24063bd6663027b78cfa1664b9f5922d54886491939c9123380126a"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.7.0/onto-linux-x86_64.tar.gz"
    sha256 "8347b7b36572f9b7c9ee92dbc26e3b5127f634f235312729b1e28e4c69eb7152"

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
