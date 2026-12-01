class Krab < Formula
  desc "5 MiB kubelet for real Kubernetes: a worker node for k3s and kubeadm on 1 GB machines"
  homepage "https://github.com/telotonet/krabkube"
  version "0.2.0"
  license "MIT"

  depends_on :linux

  on_arm do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.0/krab-v0.2.0-aarch64-unknown-linux-musl.tar.gz"
    sha256 "918d83840d5ea9fe1d8d093caea99abfe336bbd257798f00b413aca82e02f5ac"
  end
  on_intel do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.0/krab-v0.2.0-x86_64-unknown-linux-musl.tar.gz"
    sha256 "9f93b5301be6194623285c8b98c4c22748dbf5a77a14b963a42466ea78f58611"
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
