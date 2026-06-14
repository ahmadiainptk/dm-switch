# dm-switch

Script sederhana untuk switch antara display manager **greetd** (dms-greeter) dan **SDDM**.

> 🇬🇧 **English version?** See [README.md](README.md)

## 📋 Masalah

Lo punya beberapa display manager terinstall (misal `greetd` untuk DankMaterialShell dan `sddm` untuk KDE Plasma), dan mau cara cepat switch di antara keduanya tanpa harus manual jalanin `systemctl enable/disable`.

## ✨ Solusi

Dua script kecil:
- `switch-greetd` — enable greetd, disable sddm
- `switch-sddm` — enable sddm, disable greetd

Keduanya tampilkan DM yang diaktifkan dan提醒 untuk reboot.

## 🖥️ Tested on

| Item | Detail |
|------|--------|
| **OS** | CachyOS (Arch-based) |
| **Init** | systemd |
| **greetd** | with dms-greeter |
| **SDDM** | KDE Plasma default DM |

## 📦 Requirements

- `systemd` (default di Arch-based)
- Kedua `greetd` DAN `sddm` terinstall (atau salah satu yang mau di-switch)
- Reboot required setelah switch

## 🚀 Install

```bash
git clone https://github.com/ahmadiainptk/dm-switch.git
cd dm-switch
chmod +x install.sh uninstall.sh
sudo ./install.sh
```

## 🧪 Usage

```bash
sudo switch-greetd   # Switch ke greetd (dms-greeter)
sudo switch-sddm     # Switch ke SDDM
sudo reboot          # Reboot untuk apply
```

## 🗑️ Uninstall

```bash
sudo ./uninstall.sh
```

## 🔍 Apa yang Dilakukan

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

Itu aja. No magic, no service orchestration, cuma standard systemd enable/disable.

## 📁 Struktur Repo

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

**Reboot gak ganti DM**
- Cek current default: `ls -la /etc/systemd/system/display-manager.service`
- Harus pointing ke `/usr/lib/systemd/system/greetd.service` atau `sddm.service`

**"Unit not found"**
- Install DM yang missing: `sudo pacman -S greetd` atau `sudo pacman -S sddm`

## 🤝 Contributing

PR welcome! Beberapa ide:
- Tambah DM lain (misal `switch-lightdm`, `switch-gdm`)
- Tambah status check: `dm-switch status` → tampilin DM aktif
- Bikin jalan tanpa reboot (stop/start service langsung)

## 📜 License

MIT License — lihat [LICENSE](LICENSE).

## 👤 Author

**ahmadiainptk** — IT Admin di IAIN Pontianak
- GitHub: [@ahmadiainptk](https://github.com/ahmadiainptk)
- Email: ahmad.iainptk@gmail.com
