class Ctrlrsearch < Formula
  desc "Shell history for zsh, for Ctrl-R and arrow-up: one local SQLite file"
  homepage "https://github.com/Kadrian/ctrlrsearch"
  url "https://github.com/Kadrian/ctrlrsearch/releases/download/v0.2.0/ctrlrsearch-0.2.0-macos-arm64.tar.gz"
  version "0.2.0"
  sha256 "4f9e4ba4c298947ea1f1ff636b0019e9c165ae1ba9c138bb9a13451f85df8c98"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "ctrlrsearch"
  end

  def caveats
    <<~EOS
      Add this to ~/.zshrc, after anything else that binds arrow-up or Ctrl-R:
        eval "$(ctrlrsearch init zsh)"
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ctrlrsearch --version")
    assert_match "ctrlrsearch-search", shell_output("#{bin}/ctrlrsearch init zsh")
  end
end
