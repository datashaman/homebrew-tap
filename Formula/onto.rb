class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.47.1/onto-macos-arm64.tar.gz"
    sha256 "6e814152e71afed97b1eea06d3ff57e8f39f25583b1bb7cccc45d90b0d7634c9"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.47.1/onto-linux-x86_64.tar.gz"
    sha256 "9cae0d6d12ef9b649cd5dbbf7847f252753b6af89e6959be67ef4408bb26eb75"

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
