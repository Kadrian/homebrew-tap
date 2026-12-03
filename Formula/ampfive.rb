class Ampfive < Formula
  desc "Hierarchical todo list for the terminal: TUI and CLI in one binary"
  homepage "https://github.com/Kadrian/ampfive-cli"
  url "https://github.com/Kadrian/ampfive-cli/releases/download/v0.1.0/ampfive-0.1.0-macos-arm64.tar.gz"
  version "0.1.0"
  sha256 "a6a6841533b2ad7dbcf71daca100934eca3dcb2b096b6c953cf0b53e4f0ee2b6"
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
