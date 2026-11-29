class Rustytop < Formula
  desc "Tiny terminal resource monitor for Linux servers, with multi-host fleet view over SSH"
  homepage "https://github.com/telotonet/rustytop"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/telotonet/rustytop/releases/download/v0.2.1/rustytop-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "29342b4c1fa3e61a9f69cff89872569bc29e8b4d54adba45e29e0eb1e8d4c834"
    end
    on_intel do
      url "https://github.com/telotonet/rustytop/releases/download/v0.2.1/rustytop-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "0f49f06fce358f204b0d072240b131046bcb035998b63c3437e54a9d056a597d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/telotonet/rustytop/releases/download/v0.2.1/rustytop-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "55c7096595533854bdb02d04df33a5e21419fa842239282a3f32401042457e98"
    end
    on_intel do
      url "https://github.com/telotonet/rustytop/releases/download/v0.2.1/rustytop-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f78083c16270c0aea8ede38fd4b133617b3cd253c511b0b12117e518bab9cca5"
    end
  end

  def install
    bin.install Dir["*/rustytop"].first => "rustytop"
  end

  test do
    assert_match "rustytop", shell_output("#{bin}/rustytop --help")
  end
end
