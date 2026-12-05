# Zhi-Coder for OpenCode

A super-fast, no-overthinking, project-isolated OpenCode setup.
Install once, then open OpenCode by typing **`zhi`**.

> ভাষা: নিচে বাংলা এবং English দুই ভাষায় নির্দেশনা আছে।

---

## ✨ Features / ফিচার

- **Super fast** — reasoning effort minimum, tool output capped, formatter/snapshot/update-check off.
- **One file at a time** — read → fix → verify → next file; no fragmented work.
- **Project isolated** — every session stays inside its own project folder.
- **`zhi` command** — typing `zhi` opens OpenCode; `opencode` is blocked in interactive shells.
- **Fast file tools** — `fastread`, `fastfile`, `fastgrep`.
- **Ready backups** — `backup.sh` / `restore.sh` included.
- Works with any provider / model (paid or free).
- **Latest UI/UX** — every app/website uses modern fonts, Material You colors, rounded buttons and smooth animations (see `DESIGN_SYSTEM.md`).

---

## 🔧 Requirements / যা লাগবে

- Linux or Android (Termux-like) with `bash` and `curl`.
- An OpenCode install or internet access (the installer fetches it if missing).

---

## 🚀 Install / ইনস্টল

### One-line / এক লাইন

```bash
curl -fsSL https://raw.githubusercontent.com/TarikulX2007/zhi-opencode/main/bootstrap.sh | bash
```

তারপর নতুন টার্মিনালে লিখুন:

```bash
zhi
```

### Manual / ম্যানুয়াল

```bash
git clone https://github.com/TarikulX2007/zhi-opencode.git
cd zhi-opencode
chmod +x install.sh verify.sh
./install.sh
./verify.sh
source ~/.bashrc
zhi
```

### Options

```bash
SKIP_SERVICE=1 ./install.sh     # do not restart the OpenCode service
KEEP_BASHRC=1 ./install.sh      # do not overwrite your ~/.bashrc
BIN_DIR=$HOME/.local/bin ./install.sh   # where fast tools are installed
```

---

## 🎨 Design system

Any UI the agent builds follows [`DESIGN_SYSTEM.md`](DESIGN_SYSTEM.md): latest fonts, oklch / Material You colors, light + dark, rounded buttons (≥48dp) with full states, 8pt spacing, and smooth 60fps animations (reduce-motion aware). Android → Compose + Material 3, Web → modern CSS / latest Tailwind + View Transitions, Flutter → Material 3 + dynamic color.

## 📦 What it installs / কী ইনস্টল হয়

| Path | What |
| --- | --- |
| `~/.opencode/bin/opencode` | OpenCode binary (if bundled / downloaded) |
| `~/.opencode/bin/zhi` | `zhi` launcher |
| `~/.config/opencode/opencode.jsonc` | main config |
| `~/.config/opencode/agents/zhi-coder.md` | Zhi-Coder agent |
| `~/AGENTS.md` | global agent rules |
| `~/.bashrc` | `zhi` + aliases (backed up first) |
| `/usr/local/bin/fastread\|fastfile\|fastgrep` | fast file tools |

Any previous file is backed up in `~/.opencode-restore-backup-<timestamp>/`.

---

## 💻 Usage

```bash
zhi                 # open OpenCode
zhi --model provider/model
ocp ~/projects/app  # open a project folder (isolated session)
ocn ~/projects/new  # create a folder and open it
```

For CLI maintenance (service/api), use the real binary explicitly:
```bash
command opencode service status
command opencode api get /api/config
```

---

## 🧹 Uninstall

```bash
./uninstall.sh
```

---

## 📄 License

MIT — see [LICENSE](LICENSE).

## 🗄️ Backup & restore

`backup.sh` and `restore.sh` are included. See [RESTORE_GUIDE.md](RESTORE_GUIDE.md).
