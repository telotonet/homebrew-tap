class Krab < Formula
  desc "Lightweight Kubernetes worker agent for low-powered machines"
  homepage "https://github.com/telotonet/krabkube"
  version "0.2.6"
  license "MIT"

  depends_on :linux

  on_arm do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.6/krab-v0.2.6-aarch64-unknown-linux-musl.tar.gz"
    sha256 "7fbeab8a61a4aa4534bca07723bce255585422985510035d7bb49b8d8257e86d"
  end
  on_intel do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.6/krab-v0.2.6-x86_64-unknown-linux-musl.tar.gz"
    sha256 "f654f7d7e8d835af894c66c6ce3d78538266bee7510f59f29b86a06e18427e6e"
  end

  def install
    bin.install "krab"
  end

  def caveats
    <<~EOS
      krab agent needs root, cgroup v2, nftables and youki. See
      https://github.com/telotonet/krabkube/blob/main/docs/AGENT.md
    EOS
  end

  test do
    assert_match "krab agent", shell_output("#{bin}/krab 2>&1", 2)
  end
end
