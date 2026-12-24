class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.10.0/onto-macos-arm64.tar.gz"
    sha256 "089bd7b553d8ce745280227211aa1cc59b5812b9080f47f77456562c6ea6596a"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.10.0/onto-linux-x86_64.tar.gz"
    sha256 "4f1a63a475f782251ab517dc1d95bcb83c17572b33b0ea492ef8e3535c93890e"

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
