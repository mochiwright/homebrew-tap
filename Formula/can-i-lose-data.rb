class CanILoseData < Formula
  desc "Find Kubernetes credentials that can destroy data beyond recovery"
  homepage "https://github.com/mochiwright/can-i-lose-data"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/mochiwright/can-i-lose-data/releases/download/v0.6.0/can-i-lose-data_v0.6.0_darwin_arm64.tar.gz"
      sha256 "bb684bcf696663deb739e159f587d813124794a6f98a8e42981d7be1feab9d7f"
    end
    on_intel do
      url "https://github.com/mochiwright/can-i-lose-data/releases/download/v0.6.0/can-i-lose-data_v0.6.0_darwin_amd64.tar.gz"
      sha256 "8b2f7495e3fe24e603832ea929d44a2ae0c94708d23a9e842b2700e6addcc67b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mochiwright/can-i-lose-data/releases/download/v0.6.0/can-i-lose-data_v0.6.0_linux_arm64.tar.gz"
      sha256 "a145cebd4ab0af99a62e3fe37b1cd2eaf5b54316d44783742e0de75987ff328f"
    end
    on_intel do
      url "https://github.com/mochiwright/can-i-lose-data/releases/download/v0.6.0/can-i-lose-data_v0.6.0_linux_amd64.tar.gz"
      sha256 "08402002a32d822a04bc3eaa3b01dd71d144250e781347389c2d82112261fb47"
    end
  end

  def install
    bin.install "can-i-lose-data"
    # Also usable as a kubectl plugin: kubectl can-i-lose-data ...
    bin.install_symlink "can-i-lose-data" => "kubectl-can_i_lose_data"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/can-i-lose-data --version")
    assert_match "--serviceaccount", shell_output("#{bin}/can-i-lose-data 2>&1", 2)
  end
end
