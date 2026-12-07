# Homebrew Tap — Tech Wizards United (TWU LLC)

Official [Homebrew](https://brew.sh) tap for open-source CLI tools maintained by **Tech Wizards United (TWU LLC)** ([twu.software](https://twu.software)).

Works on **macOS** and **Linux** (Linuxbrew).

---

## Quick Install

### Tap once

```bash
brew tap Ethan-da-Tech-Wizard/tap
```

### Install tools

```bash
# Zero-dependency safety tools for AI agents (stop-latch, write-guard, secret-scan)
brew install Ethan-da-Tech-Wizard/tap/agent-guardrails-cli

# Read-only Linux & macOS root execution privilege escalation auditor
brew install Ethan-da-Tech-Wizard/tap/linux-privilege-audit-engine

# Multi-human & multi-AI agent coordination and consensus mesh CLI
brew install Ethan-da-Tech-Wizard/tap/magi-pact
```

Or install directly in a single command without tapping separately:

```bash
brew install Ethan-da-Tech-Wizard/tap/agent-guardrails-cli
brew install Ethan-da-Tech-Wizard/tap/linux-privilege-audit-engine
brew install Ethan-da-Tech-Wizard/tap/magi-pact
```

---

## Available Formulas

| Formula | Version | CLI Command(s) | License | Source |
| :--- | :--- | :--- | :--- | :--- |
| `agent-guardrails-cli` | `v1.0.0` | `stop-latch`, `write-guard`, `secret-scan` | MIT | [Ethan-da-Tech-Wizard/agent-guardrails](https://github.com/Ethan-da-Tech-Wizard/agent-guardrails) |
| `linux-privilege-audit-engine` | `v1.0.0` | `privilege-audit` | MIT | [Ethan-da-Tech-Wizard/linux-privilege-audit-engine](https://github.com/Ethan-da-Tech-Wizard/linux-privilege-audit-engine) |
| `magi-pact` | `v2.1.0` | `magi`, `magi-pact` | MIT OR Apache-2.0 | [Ethan-da-Tech-Wizard/magi_pact](https://github.com/Ethan-da-Tech-Wizard/magi_pact) |

---

## Updating & Uninstalling

```bash
brew update
brew upgrade agent-guardrails-cli linux-privilege-audit-engine magi-pact
```

```bash
brew uninstall agent-guardrails-cli linux-privilege-audit-engine magi-pact
brew untap Ethan-da-Tech-Wizard/tap
```

---

## License

This tap repository is licensed under the **MIT License** (see [LICENSE](LICENSE)).
Individual formulas retain their upstream licenses (`MIT` for `agent-guardrails-cli` and `linux-privilege-audit-engine`, dual `MIT OR Apache-2.0` for `magi-pact`).

---

Built by [Tech Wizards United (TWU LLC)](https://twu.software).
