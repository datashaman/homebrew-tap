class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.30.0/onto-macos-arm64.tar.gz"
    sha256 "3940c7d2648ba6a071bf0307fe28ca1bfade0500d180d1e5b378cc4434051750"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.30.0/onto-linux-x86_64.tar.gz"
    sha256 "ddac407cc1ac5d9201fabbc422dd2d91e807b6e640f3cd344f4596bd4a38073a"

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
