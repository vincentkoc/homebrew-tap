class Keymaker < Formula
  desc "Pass scoped credentials to commands and temporary SSH agents"
  homepage "https://github.com/vincentkoc/keymaker"
  version "0.3.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vincentkoc/keymaker/releases/download/v0.3.1/keymaker-0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "8085a240a6c4f0e6cfc167a3871c001517d07e11ae6812cef3c1981f800a5355"
    else
      url "https://github.com/vincentkoc/keymaker/releases/download/v0.3.1/keymaker-0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "6b5df0e67eb84e018d9d8e999263f4e19e8e4404c885592c7a2041b1c251e653"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vincentkoc/keymaker/releases/download/v0.3.1/keymaker-0.3.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ba16016ee93f2095e6f6747364b504c18e38b3772feb7b634c541372e28d8bb5"
    else
      url "https://github.com/vincentkoc/keymaker/releases/download/v0.3.1/keymaker-0.3.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e78065fb576e01639a8ae71c94e94d6bff36f7c0fc3c96c315fd91ee9f079650"
    end
  end

  def install
    bin.install "keymaker"
  end

  test do
    assert_equal "keymaker #{version}", shell_output("#{bin}/keymaker --version").strip
    config = testpath/"config"
    config.mkpath
    chmod 0700, config
    (config/"profiles.toml").write <<~TOML
      [profiles.build]
      backend = "op"
      vaults = ["abcdefghijklmnopqrstuvwxyz"]
      [profiles.build.keys]
      BUILD_TOKEN = "op://abcdefghijklmnopqrstuvwxyz/ci/token"
    TOML
    chmod 0600, config/"profiles.toml"
    ENV["KEYMAKER_CONFIG_DIR"] = config.to_s
    ENV["KEYMAKER_SSH_CONFIG"] = (testpath/"no-ssh-config").to_s
    assert_match "not registered", shell_output("#{bin}/keymaker run build --key PROD_TOKEN -- echo unexpected 2>&1", 2)
  end
end
