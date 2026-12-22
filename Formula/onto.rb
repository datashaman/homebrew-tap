class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.14.0/onto-macos-arm64.tar.gz"
    sha256 "007fb8497adb31535af7d51a4dfdb6ceb7e6c1e8cdc7dcdb175c62e2361a1b7f"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.14.0/onto-linux-x86_64.tar.gz"
    sha256 "feaf9b9a28676afa15736264cda8b468ccfb7daea2709ad83079a48498ec8856"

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
