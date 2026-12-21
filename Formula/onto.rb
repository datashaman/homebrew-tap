class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.4.0/onto-macos-arm64.tar.gz"
    sha256 "020e22a83a588364ce220711f5556655a4bedca11faa7b25f4a9ece030448500"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.4.0/onto-linux-x86_64.tar.gz"
    sha256 "748a57ca1dce3404bf9da0b965e8dc64556e0295ac2a1c9c9a9dcc9351a96fa8"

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
