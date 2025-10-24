# HostsFileUpdater

A simple Windows batch script that lets you easily add a new IP-to-domain mapping to your system hosts file.  
This is useful for developers who want to quickly map custom local or testing domains without editing the hosts file manually.

---

## Features

- Checks for **Administrator privileges** automatically.
- Prompts user for **IP address** and **domain name**.
- Verifies whether the domain already exists in the hosts file.
- Adds new entries safely to `C:\Windows\System32\drivers\etc\hosts`.
- **Flushes the DNS cache** to apply changes immediately.
- User-friendly messages with success/error info.

---

## Usage

1. **Download** or **clone** this repository:
   ```bash
   git clone https://github.com/ihebhafdallah/HostsFileUpdater.git
   cd HostsFileUpdater
