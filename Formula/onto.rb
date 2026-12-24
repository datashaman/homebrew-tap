class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.7.0/onto-macos-arm64.tar.gz"
    sha256 "cf6a3d64a099a0b39212495f9d88088db3603687cf2e6583d9e170dc6fd5775c"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.7.0/onto-linux-x86_64.tar.gz"
    sha256 "ea4cb47e652fb367bff87964d4033ed4587d74705dc91e7fb1b2163379d093e9"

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
