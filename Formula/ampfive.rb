class Ampfive < Formula
  desc "Hierarchical todo list for the terminal: TUI and CLI in one binary"
  homepage "https://github.com/Kadrian/ampfive-cli"
  url "https://github.com/Kadrian/ampfive-cli/releases/download/v0.1.2/ampfive-0.1.2-macos-arm64.tar.gz"
  version "0.1.2"
  sha256 "04f4e09a64dfa82fdba9a1618a34b3730d9d6ba6ff491370f351729b0817f95f"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "ampfive"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ampfive --version")
  end
end
