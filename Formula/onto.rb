class Onto < Formula
  desc "Give AI agents purpose-bound access to data through SQL and MCP"
  homepage "https://github.com/datashaman/onto"
  license "MIT"

  on_macos do
    url "https://github.com/datashaman/onto/releases/download/v1.38.0/onto-macos-arm64.tar.gz"
    sha256 "af408f8b6da3385d2e881cce128e1a15817a400eff0f0cb403258efd67779aa7"

    depends_on arch: :arm64
  end

  on_linux do
    url "https://github.com/datashaman/onto/releases/download/v1.38.0/onto-linux-x86_64.tar.gz"
    sha256 "c06fb402ed133b705a2f1c8f25b4437d3362dfba86c8dc5ce20c9739e10f08fd"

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
