class AgentGuardrailsCli < Formula
  desc "Zero-dependency safety tools for AI agents: stop-latch, write-guard, and secret-scan"
  homepage "https://github.com/Ethan-da-Tech-Wizard/agent-guardrails"
  url "https://github.com/Ethan-da-Tech-Wizard/agent-guardrails/archive/27e4852395fadd6e23745dc3e234882473691c82.tar.gz"
  version "1.0.0"
  sha256 "e60adfdd256db0ae73980f15a7b3dfa9b8fcb02668f192c4cf6647362e820486"
  license "MIT"

  depends_on "python@3.12"

  def install
    libexec.install "stop_latch", "write_guards", "secret_scan_suite"

    {
      "stop-latch"  => "stop_latch/scripts/stop_latch.py",
      "write-guard" => "write_guards/scripts/write_guard.py",
      "secret-scan" => "secret_scan_suite/scripts/secret_scan.py",
    }.each do |cmd, script|
      (bin/cmd).write <<~EOS
        #!/bin/bash
        exec "#{Formula["python@3.12"].opt_bin}/python3.12" "#{libexec}/#{script}" "\$@"
      EOS
      chmod 0755, bin/cmd
    end
  end

  test do
    assert_match "STOP absent", shell_output("#{bin}/stop-latch")
    assert_match "lock-status", shell_output("#{bin}/write-guard --help")
    assert_match "secret_scan:", shell_output("#{bin}/secret-scan --help")
  end
end
