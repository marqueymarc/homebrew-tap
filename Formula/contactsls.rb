class Contactsls < Formula
  desc "Read-only viewer for local macOS Contacts"
  homepage "https://github.com/marqueymarc/contactsls"
  url "https://github.com/marqueymarc/contactsls/archive/refs/tags/v1.0.3.tar.gz"
  sha256 "d6cce89ba7505eebda4365224ffd121b159ce64331d14b66e7ed1c47d8fc15be"
  license "MIT"

  depends_on "swift" => :build

  def install
    system "swiftc", "-framework", "CoreLocation", "helpers/reverse-geocode.swift", "-o", "reverse-geocode"
    bin.install "contactsls"
    libexec.install "reverse-geocode"
    zsh_completion.install "completions/_contactsls"
  end

  test do
    assert_match "List contacts from local macOS Contacts databases", shell_output("#{bin}/contactsls --help")
  end
end
