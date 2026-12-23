class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.29.0/onto-macos-arm64.tar.gz"
    sha256 "3ed37cfeed2777582057de70e6bc9612f2d8da6ac90c46778c1c640bf690d5a4"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.29.0/onto-linux-x86_64.tar.gz"
    sha256 "33df74116c2e013ec22764edb8114fe27c8c7773662f5cb3c752573e732e5f11"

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
