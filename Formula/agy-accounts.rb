class AgyAccounts < Formula
  desc "Multi-account switcher for Google Antigravity CLI (agy)"
  homepage "https://github.com/saumiktewari/antigravity-multi-account"
  version "0.1.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/saumiktewari/antigravity-multi-account/releases/download/v0.1.1/agy-accounts-aarch64-apple-darwin.tar.gz"
      sha256 "37cd07514f86d4061c4ef0dd814fb0f3fae22dde752f06ef6fcc7591f784fe60"
    end
    on_intel do
      url "https://github.com/saumiktewari/antigravity-multi-account/releases/download/v0.1.1/agy-accounts-x86_64-apple-darwin.tar.gz"
      sha256 "ad0dc457aad4a0bc0742f94c2add6f5631d92b70564432c1e909747cb42a7b6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/saumiktewari/antigravity-multi-account/releases/download/v0.1.1/agy-accounts-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "251689e12823cc10cbe49bd2236abd619980f095cd075d9fb22c351defafe629"
    end
    on_intel do
      url "https://github.com/saumiktewari/antigravity-multi-account/releases/download/v0.1.1/agy-accounts-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "755ff04b3752527f51a808f879c0f00344bb0aeaf9437ea5d4a0eb75ce0f7eee"
    end
  end

  def install
    bin.install "agy-accounts"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/agy-accounts --version")
  end
end
