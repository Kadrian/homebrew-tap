class Ampfive < Formula
  desc "Hierarchical todo list for the terminal: TUI and CLI in one binary"
  homepage "https://github.com/Kadrian/ampfive-cli"
  url "https://github.com/Kadrian/ampfive-cli/releases/download/v0.1.3/ampfive-0.1.3-macos-arm64.tar.gz"
  version "0.1.3"
  sha256 "34b0952bb7c4c9149b30376b5d1abe86de2dd5b3cf5666084ff60e5ac70172bb"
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
