class Slpaste < Formula
  desc "pbpaste for your current macOS text selection (AX-first, non-destructive, launcher-aware)"
  homepage "https://github.com/marqueymarc/slpaste"
  url "https://github.com/marqueymarc/slpaste/releases/download/v0.1.0/slpaste-0.1.0-macos-universal.tar.gz"
  sha256 "a1340a4349862bcf7b7978211c3ce508f45e51b2c64309328d861a1f0f52be7a"
  license "MIT"
  version "0.1.0"

  depends_on :macos

  def install
    bin.install "slpaste"
  end

  def caveats
    <<~EOS
      macOS checks Accessibility permission against the parent app that invokes slpaste
      (e.g. Raycast, Alfred, Terminal, iTerm2) — not slpaste itself.
      Enable it in: System Settings -> Privacy & Security -> Accessibility.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/slpaste --version")
  end
end
