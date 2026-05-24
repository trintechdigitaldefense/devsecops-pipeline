# --- SECURE DEVSECOPS PIPELINE ---

secup() {
    # 1. Start Tor only if it's not already running
    if ! pgrep -x "tor" > /dev/null; then
        echo "[*] Starting Tor service..."
        service tor start
    else
        echo "[*] Tor service is already running."
    fi

    # 2. Setup Workspace
    mkdir -p ~/workspace_active

    # 3. Decrypt and Unpack (Removed --batch to allow password prompt)
    if [ -f ~/vault.tar.gpg ]; then
        echo "[*] Decrypting Vault (Please enter password below):"
        gpg --decrypt ~/vault.tar.gpg | tar -xz -C ~/workspace_active
        echo "[+] Pipeline ACTIVE. Vault unpacked into workspace."
    else
        echo "[!] No existing vault.tar.gpg found."
    fi
}

secdown() {
    echo "[*] Packing and Encrypting Vault..."
    # Encrypt (Removed --batch to allow password prompt)
    tar -cz -C ~/workspace_active . | gpg --symmetric --cipher-algo AES256 -o ~/vault.tar.gpg

    echo "[*] Sanitizing Workspace (Secure Shred)..."
    # Shred files
    find ~/workspace_active -type f -exec shred -u -n 3 {} + 2>/dev/null
    rm -rf ~/workspace_active

    echo "[*] Stopping Tor service..."
    service tor stop

    echo "[+] Pipeline SECURED."
}

