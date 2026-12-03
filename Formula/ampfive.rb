class Ampfive < Formula
  desc "Hierarchical todo list for the terminal: TUI and CLI in one binary"
  homepage "https://github.com/Kadrian/ampfive-cli"
  url "https://github.com/Kadrian/ampfive-cli/releases/download/v0.1.1/ampfive-0.1.1-macos-arm64.tar.gz"
  version "0.1.1"
  sha256 "ac995d2505f7c11d0db8744edbbe3aa3acf7538eb3b2da8c1af10a68029b09fd"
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
