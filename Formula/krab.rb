class Krab < Formula
  desc "Lightweight Kubernetes worker agent for low-powered machines"
  homepage "https://github.com/telotonet/krabkube"
  version "0.2.7"
  license "MIT"

  depends_on :linux

  on_arm do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.7/krab-v0.2.7-aarch64-unknown-linux-musl.tar.gz"
    sha256 "c504689d97e39bf09578f22911500fc3571dfd45d1e8ddd3e5edf2b96a8e027f"
  end
  on_intel do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.7/krab-v0.2.7-x86_64-unknown-linux-musl.tar.gz"
    sha256 "1926aeb8e3fbff6904c914b80d9aabb22777f5af365ed2b3c8a7db9c167b1302"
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
