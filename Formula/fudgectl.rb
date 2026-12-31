class Fudgectl < Formula
  desc "Disaster recovery for applications deployed with uncloud"
  homepage "https://github.com/fudgedr-project/fudgedr"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/fudgedr-project/fudgedr/releases/download/v0.1.4/fudgectl_0.1.4_darwin_amd64.tar.gz"
      sha256 "3191e970f40ffb3f227b88080f34e234e1d7a6137aa72d1d7845066bbf299529"
    end
    if Hardware::CPU.arm?
      url "https://github.com/fudgedr-project/fudgedr/releases/download/v0.1.4/fudgectl_0.1.4_darwin_arm64.tar.gz"
      sha256 "46b4ce36e170edfb90bc96124e7aec3912bf91d8af5757ecbc29e98a9f63a210"
    end
  end

  on_linux do
    if Hardware::CPU.intel? && Hardware::CPU.is_64_bit?
      url "https://github.com/fudgedr-project/fudgedr/releases/download/v0.1.4/fudgectl_0.1.4_linux_amd64.tar.gz"
      sha256 "4ba86cce1c86459b3b6f9e0bcaf973e4a9e527bd505cb57eee10eecb43ee0df2"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/fudgedr-project/fudgedr/releases/download/v0.1.4/fudgectl_0.1.4_linux_arm64.tar.gz"
      sha256 "cdcb58b6c50ea0338bc8009194c16b6f51525422594808a58246f8d6fed07337"
    end
  end

  def install
    bin.install "fudgectl"
    doc.install "LICENSE", "THIRD_PARTY_NOTICES.md"
  end

  def caveats
    <<~EOS
      Provisioning commands require `uc` on PATH and SSH access to target hosts,
      plus Docker on hosts as documented in the fudgedr README.
      Homebrew installs only the operator CLI; hosts receive `fudge` and `restic`
      from `fudgectl init` and `fudgectl sync`.
      After upgrading fudgectl, run `fudgectl --env <env> sync` to ship the
      updated embedded fudge/restic binaries to hosts.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/fudgectl --version")
    system bin/"fudgectl", "scaffold", "--dir", testpath/"app", "--project", "demo"
    env_file = testpath/"app/env.production.sh"
    assert_predicate env_file, :file?
    assert_equal "600", (env_file.stat.mode & 0o777).to_s(8)
    assert_predicate testpath/"app/fudge.toml", :file?
  end
end
