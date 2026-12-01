class Krab < Formula
  desc "5 MiB kubelet for real Kubernetes: a worker node for k3s and kubeadm on 1 GB machines"
  homepage "https://github.com/telotonet/krabkube"
  version "0.2.2"
  license "MIT"

  depends_on :linux

  on_arm do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.2/krab-v0.2.2-aarch64-unknown-linux-musl.tar.gz"
    sha256 "415d45cc2218e3ac3f7930bb9730209883c75c5120693451c18a15895580ca42"
  end
  on_intel do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.2/krab-v0.2.2-x86_64-unknown-linux-musl.tar.gz"
    sha256 "ba63e39aacec9fd1252801d239be009f48b03249256cd0b7e77779ed72067cbb"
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
