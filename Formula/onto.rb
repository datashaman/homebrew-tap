class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v0.8.0/onto-macos-arm64.tar.gz"
    sha256 "2bc7213821181eba697e1cff8109aae3dbeae22d4f8b6e751b0d48949c865b27"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v0.8.0/onto-linux-x86_64.tar.gz"
    sha256 "638779121eda6c7f685b0eedf6051c0a90b08600bd842495bedebbabecbb023a"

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
