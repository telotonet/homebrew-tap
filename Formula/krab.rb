class Krab < Formula
  desc "5 MiB kubelet for real Kubernetes: a worker node for k3s and kubeadm on 1 GB machines"
  homepage "https://github.com/telotonet/krabkube"
  version "0.2.5"
  license "MIT"

  depends_on :linux

  on_arm do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.5/krab-v0.2.5-aarch64-unknown-linux-musl.tar.gz"
    sha256 "8e676df5053ad439156d2cf00a4158c806a8150d04bc0a86e1e534840f92ce9d"
  end
  on_intel do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.5/krab-v0.2.5-x86_64-unknown-linux-musl.tar.gz"
    sha256 "e06030e9c2eee19fd26a228bb789c0688a0c28e5a70e397577c9e6e18c6d18aa"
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
