class Krab < Formula
  desc "5 MiB kubelet for real Kubernetes: a worker node for k3s and kubeadm on 1 GB machines"
  homepage "https://github.com/telotonet/krabkube"
  version "0.2.4"
  license "MIT"

  depends_on :linux

  on_arm do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.4/krab-v0.2.4-aarch64-unknown-linux-musl.tar.gz"
    sha256 "c993efbdd496607a89c1a10c8c5f0bb24d23dae15310569573a0f43349f807cc"
  end
  on_intel do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.4/krab-v0.2.4-x86_64-unknown-linux-musl.tar.gz"
    sha256 "c80a494c9e82f57e43fc0cf3f7a4d5aaf0b7cef45aa86e67c15fde4b161c2b9b"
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
