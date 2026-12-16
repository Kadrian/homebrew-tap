class Ampfive < Formula
  desc "Hierarchical todo list for the terminal: TUI and CLI in one binary"
  homepage "https://github.com/Kadrian/ampfive-cli"
  url "https://github.com/Kadrian/ampfive-cli/releases/download/v0.1.4/ampfive-0.1.4-macos-arm64.tar.gz"
  version "0.1.4"
  sha256 "2e38b50272945f43d3697864b9a32a7a8e7355820fc45fa690c36ce7fc02cbe9"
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
