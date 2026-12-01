class Krab < Formula
  desc "5 MiB kubelet for real Kubernetes: a worker node for k3s and kubeadm on 1 GB machines"
  homepage "https://github.com/telotonet/krabkube"
  version "0.2.1"
  license "MIT"

  depends_on :linux

  on_arm do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.1/krab-v0.2.1-aarch64-unknown-linux-musl.tar.gz"
    sha256 "17d3fc4e84dec9fb3463c5f4624ecccb73bb932962697b9ec3e6d292a229d9f8"
  end
  on_intel do
    url "https://github.com/telotonet/krabkube/releases/download/v0.2.1/krab-v0.2.1-x86_64-unknown-linux-musl.tar.gz"
    sha256 "d0053fadd899730449b9e06977b79ded178dabd96de25a0c64c582c0c6fc7b50"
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
