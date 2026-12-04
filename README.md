
# 🧚 FairyHider
## 👨‍💻 Author

**Zulqarnain Waheed**

Creator and developer of FairyHider.

### ✨ A Little Privacy Magic for Kali Linux

FairyHider is a lightweight Bash-based MAC address management utility designed for Kali Linux.

Featuring a colorful fairy-inspired terminal interface, FairyHider provides simple tools for viewing, randomizing, and restoring network interface MAC addresses.

---

## 🌸 Features

- ✨ Colorful fairy-themed terminal interface
- 🔍 Network interface detection
- 📡 View current MAC addresses
- 🎲 Random MAC address generation
- 🔄 Restore permanent hardware MAC address
- 🛠️ Automatic dependency installation
- 💻 Global terminal command support
- 🧹 Easy uninstallation

---

## 🖥️ Requirements

- Kali Linux or compatible Debian-based Linux
- Bash
- Root privileges (sudo)
- macchanger
- iproute2
- gawk

---

## 💜 Installation

Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/FairyHider.git
```

Enter the project directory:

```bash
cd FairyHider
```

Make the scripts executable:

```bash
chmod +x fairyhider.sh install.sh uninstall.sh
```

Run the installer:

```bash
sudo ./install.sh
```

---

## 🧚 Usage

After installation, launch FairyHider from any terminal:

```bash
sudo fairyhider
```

### Available options

| Option | Description |
|--------|-------------|
| 1 | Show MAC Address |
| 2 | Randomize MAC Address |
| 3 | Restore Permanent MAC |
| 4 | Show Network Interfaces |
| 5 | About FairyHider |
| 0 | Exit |

---

## 🗑️ Uninstallation

Navigate to the cloned project directory:

```bash
sudo ./uninstall.sh
```

---

## ⚠️ Disclaimer

FairyHider is intended for authorized network administration,
privacy testing, and educational purposes.

Only use this software on devices and networks you own
or have explicit permission to administer.

Changing a MAC address may interrupt network connectivity.

The restore option uses the hardware-reported permanent MAC
address and may not restore a previously configured address.

The developers are not responsible for misuse or damage
resulting from the use of this software.

---

## 🛠️ Built With

- Bash
- macchanger
- iproute2
- Kali Linux

---

## 🚀 Project Status

Current version: **1.2**

Development is ongoing.

Planned features:

- Custom MAC address input
- Session-based MAC backup and restoration
- Network interface status monitoring
- Operation logging
- Debian package (.deb) support

---

## 📜 License

This project is licensed under the MIT License.
See the LICENSE file for details.

---

### 💜 Made with a little magic and Bash.
