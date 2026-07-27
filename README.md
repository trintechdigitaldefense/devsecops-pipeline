# Secure DevSecOps Pipeline

> **TrinTech Digital Defense** — Encrypted, Tor-Integrated Security Automation Framework

![Shell](https://img.shields.io/badge/Shell-Bash-blue.svg)
![Security](https://img.shields.io/badge/Security-AES--256-red.svg)
![Anonymity](https://img.shields.io/badge/Tor-Integrated-green.svg)

---

## Overview

A robust, lightweight automation framework for security professionals. Provides an encrypted workspace environment with Tor-based network masking and forensic-grade teardown capabilities — all optimized for mobile (Termux) and desktop environments.

## Features

### 🔐 AES-256 Encrypted Vault
- Securely stores sensitive files, credentials, and scan results
- Files encrypted before writing to disk
- Automatic decryption on workspace mount

### 🌐 Tor Network Integration
- Starts Tor service automatically (with idempotency check — won't duplicate)
- Routes scanning and reconnaissance traffic through Tor circuits
- Verifies Tor connectivity before operations begin
- Graceful shutdown preserves anonymity

### 🗑️ Forensic Shredding
- Secure file deletion on workspace teardown
- Overwrites data with random patterns before removal
- Prevents data recovery through standard forensic tools
- Clean session exit on pipeline stop

### 📱 Mobile-First Design
- Runs on Android via Termux-Ubuntu proot
- Works on Samsung A16 and similar devices
- FUSE-less — no filesystem overlay dependencies required
- Minimal memory footprint for constrained environments

## Installation

```bash
# Add to your shell profile
echo 'source ~/devsecops-pipeline/pipeline.sh' >> ~/.bashrc
source ~/.bashrc

# Or run directly
git clone https://github.com/trintechdigitaldefense/devsecops-pipeline.git
cd devsecops-pipeline
source pipeline.sh
```

## Pipeline Functions

```bash
# Start the secure environment
secup          # Initialize encrypted workspace + Tor

# Available commands (see pipeline.sh):
secure_env    # Full secure environment setup
tor_check     # Verify Tor connectivity
vault_op      # Encrypted vault operations
teardown      # Secure workspace teardown with shredding
```

## Architecture

```
pipeline.sh     # Main entry — environment setup, Tor integration, lifecycle management
```

## Requirements

- Bash 4.0+
- `tor` package (auto-installed if missing)
- `openssl` for encryption operations
- Linux/Android (Termux) environment

## License

All Rights Reserved — TrinTech Digital Defense

## About

TrinTech Digital Defense is a Trinidad & Tobago cybersecurity consultancy.

- 🌐 [trintechdigitaldefense.github.io](https://trintechdigitaldefense.github.io)
- 📧 [trintechdigitaldefense@gmail.com](mailto:trintechdigitaldefense@gmail.com)
- 📱 +1 (868) 362-0679

---

*DEFEND. DETECT. DOMINATE. 🇹🇹*
