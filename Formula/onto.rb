class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.5.0/onto-macos-arm64.tar.gz"
    sha256 "c848b9da63d0548d1e747b5fd6d297517d027e78335f9c4dacac116893aef3d4"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.5.0/onto-linux-x86_64.tar.gz"
    sha256 "2333735a2412a20794aae42067cbe105ab0426a57ec0d0b78e2daf076a67dcd8"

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
