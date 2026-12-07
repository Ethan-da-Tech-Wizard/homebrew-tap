class MagiPact < Formula
  desc "Multi-human and multi-AI agent coordination and consensus mesh CLI"
  homepage "https://github.com/Ethan-da-Tech-Wizard/magi_pact"
  url "https://github.com/Ethan-da-Tech-Wizard/magi_pact/archive/refs/tags/v2.1.0.tar.gz"
  sha256 "786580efb5aed2944029f4da5a1b38849b4a088c3c7ec8c849c7b34f257a45d4"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on "python@3.12"

  def install
    libexec.install "pact", "bin"
    %w[magi magi-pact].each do |cmd|
      (bin/cmd).write <<~EOS
        #!/bin/bash
        exec "#{Formula["python@3.12"].opt_bin}/python3.12" "#{libexec}/bin/magi_pact" "\$@"
      EOS
      chmod 0755, bin/cmd
    end
  end

  test do
    output = shell_output("#{bin}/magi-pact --help")
    assert_match "Magi Pact: 32-Seat Multi-Agent Federated Consensus Mesh", output

    system bin/"magi", "--dir", testpath/"mesh", "init"
    assert_match "MAGI PACT: 32-SEAT FEDERATED MESH STATUS",
                 shell_output("#{bin}/magi --dir #{testpath}/mesh status")
  end
end
