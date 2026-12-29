class Autosecure < Formula
  desc "Block known bad IPs from threat feeds using the local firewall"
  homepage "https://github.com/vincentkoc/autosecure"
  url "https://github.com/vincentkoc/autosecure/releases/download/v3.2.0/autosecure-v3.2.0.tar.gz"
  sha256 "ac4a31358f0dadb6bf17bdc7dac5c732d6cd8edfd70dd35878ae6f8afd27b556"
  license "MIT"
  version "3.2.0"

  depends_on "bash"
  depends_on "jq"
  depends_on "python3"

  def install
    libexec.install "autosecure.sh" => "autosecure"
    (bin/"autosecure").write_env_script libexec/"autosecure",
      PATH: "#{Formula["bash"].opt_bin}:#{Formula["jq"].opt_bin}:#{Formula["python3"].opt_bin}:${PATH}"
    man8.install "man/autosecure.8" if File.exist?("man/autosecure.8")
    doc.install "README.md", "LICENSE.md"
  end
end
