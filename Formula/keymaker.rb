class Keymaker < Formula
  desc "Pass scoped credentials to commands and temporary SSH agents"
  homepage "https://github.com/vincentkoc/keymaker"
  version "0.1.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vincentkoc/keymaker/releases/download/v0.1.0/keymaker-0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "79074c47f9b6a744f0406ca76468ccf6cc69fa337e0879249d893056a7e18f14"
    else
      url "https://github.com/vincentkoc/keymaker/releases/download/v0.1.0/keymaker-0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "1803165a3b4421d6ea10cecb9f9e3d66d34883b2cdc9dc9c07f5b3cd5ea6388c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/vincentkoc/keymaker/releases/download/v0.1.0/keymaker-0.1.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "07b3e0499edfcb969b701ae3a54f37e2475865b46ed0e7486ef8b9f15eca25fd"
    else
      url "https://github.com/vincentkoc/keymaker/releases/download/v0.1.0/keymaker-0.1.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "dcb69a22b4dca3f5c28104ffdbda6708efd7287a7f602bd82a60e59d95d43d46"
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
