class Contactsls < Formula
  desc "Read-only viewer for local macOS Contacts"
  homepage "https://github.com/marqueymarc/contactsls"
  url "https://github.com/marqueymarc/contactsls/archive/refs/tags/v1.0.2.tar.gz"
  sha256 "07ee0842e5c64797cb706d8ffbf3aff2ed43d9d25ecf4d8438f5c581aea149ab"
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
