class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.8.0/onto-macos-arm64.tar.gz"
    sha256 "86603ba613cbcfb9264e528e87a61961526e93336bca7050c41938995d8346c5"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.8.0/onto-linux-x86_64.tar.gz"
    sha256 "7af4e69f47ce103bda778ba1c966a1a7b021cba3297099a8e0a9239a60436812"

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
