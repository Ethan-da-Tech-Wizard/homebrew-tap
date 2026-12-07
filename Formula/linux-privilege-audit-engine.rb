class LinuxPrivilegeAuditEngine < Formula
  desc "Read-only Linux and macOS root execution privilege escalation auditor"
  homepage "https://github.com/Ethan-da-Tech-Wizard/linux-privilege-audit-engine"
  url "https://github.com/Ethan-da-Tech-Wizard/linux-privilege-audit-engine/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "829f589313e30c810766e903fe85782b3cab3556861c6562fda5ed42366b19f6"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "scripts/root_exec_audit.py"
    (bin/"privilege-audit").write <<~EOS
      #!/bin/bash
      exec "#{Formula["python@3.12"].opt_bin}/python3.12" "#{libexec}/root_exec_audit.py" "\$@"
    EOS
    chmod 0755, bin/"privilege-audit"
  end

  test do
    output = shell_output("#{bin}/privilege-audit --help")
    assert_match "Find anything root runs or sources", output
  end
end
