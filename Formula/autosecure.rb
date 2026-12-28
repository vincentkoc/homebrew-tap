class Autosecure < Formula
  desc "Block known bad IPs from threat feeds using the local firewall"
  homepage "https://github.com/vincentkoc/autosecure"
  url "https://github.com/vincentkoc/autosecure/releases/download/v3.1.0/autosecure-v3.1.0.tar.gz"
  sha256 "f3f4c8aa912df8b592e36e2375efa061dac99c9a0c8d6fc31953abd13d168da1"
  license "MIT"
  version "3.1.0"

  depends_on "bash"
  depends_on "jq"
  depends_on "python3"

  def install
    bin.install "autosecure.sh" => "autosecure"
    man8.install "man/autosecure.8" if File.exist?("man/autosecure.8")
    doc.install "README.md", "LICENSE.md"
  end
end
