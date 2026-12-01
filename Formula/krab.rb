class Krab < Formula
  desc "5 MiB kubelet for real Kubernetes: a worker node for k3s and kubeadm on 1 GB machines"
  homepage "https://github.com/telotonet/krabkube"
  version "0.2.3"
  license "MIT"

  depends_on :linux

  on_arm do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.3/krab-v0.2.3-aarch64-unknown-linux-musl.tar.gz"
    sha256 "01a7d810f5cc67ea60571fb4679631a6e5a84c1fdf4c5431f2ab95322937429e"
  end
  on_intel do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.3/krab-v0.2.3-x86_64-unknown-linux-musl.tar.gz"
    sha256 "2a111aeada6a1aa35ec45b45491be9f4ede60d4177651cf1ce8b8937a26f46cc"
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
