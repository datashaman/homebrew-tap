class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.15.0/onto-macos-arm64.tar.gz"
    sha256 "5a4958c787b392909c91ced0d85e03f70d4357ae45e089fa6f167e74730913bb"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.15.0/onto-linux-x86_64.tar.gz"
    sha256 "35a57e7df441651bf91d9f45163223d92ffbf7a6daf1c1c6222d6c0dfec1bfee"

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
