class Contactsls < Formula
  desc "Read-only viewer for local macOS Contacts"
  homepage "https://github.com/marqueymarc/contactsls"
  url "https://github.com/marqueymarc/contactsls/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "e35fada6084cc14a52d33779dc9bc718f657a49b1502f92877064a81202f34b3"
  license "MIT"

  depends_on "swift" => :build

  def install
    system "swiftc", "-framework", "CoreLocation", "helpers/reverse-geocode.swift", "-o", "reverse-geocode"
    system "swiftc", "-framework", "Contacts", "helpers/active-sources.swift", "-o", "active-sources"
    bin.install "contactsls"
    libexec.install "reverse-geocode"
    libexec.install "active-sources"
    zsh_completion.install "completions/_contactsls"
  end

  test do
    assert_match "List contacts from local macOS Contacts databases", shell_output("#{bin}/contactsls --help")
  end
end
