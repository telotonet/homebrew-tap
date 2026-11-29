class Rustytop < Formula
  desc "Tiny terminal resource monitor for Linux servers, with multi-host fleet view over SSH"
  homepage "https://github.com/telotonet/rustytop"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/telotonet/rustytop/releases/download/v0.2.2/rustytop-v0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "8c75a7c2632ae6a1fd34b5b44c3d4a87a82377d2f6f81ec34514c9b2ac0e7ad5"
    end
    on_intel do
      url "https://github.com/telotonet/rustytop/releases/download/v0.2.2/rustytop-v0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "cf36b7415191767137d1fa6a4d4a58fb27d1a436b98cf56628f770da2e28df82"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/telotonet/rustytop/releases/download/v0.2.2/rustytop-v0.2.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ffc40d61ee2dc2c19c1026a229571ff34e734dd3b8e8f134dccd1ecb7ead0113"
    end
    on_intel do
      url "https://github.com/telotonet/rustytop/releases/download/v0.2.2/rustytop-v0.2.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f4405ebf755ef16b3098eb2285fe3af7b21cda21c8998e033c8a2a37385ea673"
    end
  end

  def install
    bin.install "rustytop"
  end

  test do
    assert_match "rustytop", shell_output("#{bin}/rustytop --help")
  end
end
