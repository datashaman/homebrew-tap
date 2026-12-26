class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.34.0/onto-macos-arm64.tar.gz"
    sha256 "6bae0cf1b363ffd3256730c9b9f250c8b01edc5b161ad807643d96fb09ef7d7c"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.34.0/onto-linux-x86_64.tar.gz"
    sha256 "d8d8910f93ded2b5ad32afa290c1bca5955763d627bb81775982a90ff7d8685d"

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
