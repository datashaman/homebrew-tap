class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.15.0/onto-macos-arm64.tar.gz"
    sha256 "c6a4fc72f8acd0412e6cbd627bf68dc5ce0e623bac516d578331acdd6273e2c5"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.15.0/onto-linux-x86_64.tar.gz"
    sha256 "76e53f44df3de5bbd30dae0062231d7396cabe34f080d8bca714e6f10dc752da"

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
