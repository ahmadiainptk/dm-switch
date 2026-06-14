# dm-switch

Simple toggle scripts to switch between **greetd** (dms-greeter) and **SDDM** display managers.

> 🇮🇩 **Bahasa Indonesia?** Lihat [README_ID.md](README_ID.md)

## 📋 The Problem

You have multiple display managers installed (e.g. `greetd` for DankMaterialShell and `sddm` for KDE Plasma), and you want a quick way to switch between them without manually running `systemctl enable/disable`.

## ✨ The Solution

Two tiny scripts:
- `switch-greetd` — enable greetd, disable sddm
- `switch-sddm` — enable sddm, disable greetd

Both display which DM is being activated and remind you to reboot.

## 🖥️ Tested on

| Item | Detail |
|------|--------|
| **OS** | CachyOS (Arch-based) |
| **Init** | systemd |
| **greetd** | with dms-greeter |
| **SDDM** | KDE Plasma default DM |

## 📦 Requirements

- `systemd` (default on Arch-based distros)
- Both `greetd` AND `sddm` installed (or just the one you want to switch to)
- Reboot required after switching

## 🚀 Install

```bash
git clone https://github.com/ahmadiainptk/dm-switch.git
cd dm-switch
chmod +x install.sh uninstall.sh
sudo ./install.sh
```

## 🧪 Usage

```bash
sudo switch-greetd   # Switch to greetd (dms-greeter)
sudo switch-sddm     # Switch to SDDM
sudo reboot          # Reboot to apply
```

## 🗑️ Uninstall

```bash
sudo ./uninstall.sh
```

## 🔍 What It Does

`switch-greetd`:
```bash
systemctl disable sddm.service --quiet
systemctl enable greetd.service --quiet
```

`switch-sddm`:
```bash
systemctl disable greetd.service --quiet
systemctl enable sddm.service --quiet
```

That's it. No magic, no service orchestration, just the standard systemd enable/disable commands.

## 📁 Repo Structure

```
dm-switch/
├── README.md           (English)
├── README_ID.md        (Bahasa Indonesia)
├── LICENSE
├── install.sh          # Installer
├── uninstall.sh        # Uninstaller
└── scripts/
    ├── switch-greetd
    └── switch-sddm
```

## 🔍 Troubleshooting

**Reboot doesn't change DM**
- Check current default: `ls -la /etc/systemd/system/display-manager.service`
- Should point to `/usr/lib/systemd/system/greetd.service` or `sddm.service`

**"Unit not found"**
- Install missing DM: `sudo pacman -S greetd` or `sudo pacman -S sddm`

## 🤝 Contributing

PRs welcome! Some ideas:
- Add more DMs (e.g. `switch-lightdm`, `switch-gdm`)
- Add a status check: `dm-switch status` → show active DM
- Make it work without reboot (stop/start services directly)

## 📜 License

MIT License — see [LICENSE](LICENSE).

## 👤 Author

**ahmadiainptk** — IT Admin at IAIN Pontianak
- GitHub: [@ahmadiainptk](https://github.com/ahmadiainptk)
- Email: ahmad.iainptk@gmail.com
