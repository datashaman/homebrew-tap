class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.24.0/onto-macos-arm64.tar.gz"
    sha256 "660687efa438d522d4a584bb5ceffad747c589c1ca862ff10a210bd002b7880b"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.24.0/onto-linux-x86_64.tar.gz"
    sha256 "7b9b2634211c08319cc991a3be033fe368df0e2af86eeadba09ea5dd37ddcd63"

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
