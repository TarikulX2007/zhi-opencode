# OpenCode / Zhi-Coder — Backup & Restore Guide (বাংলা)

এই ফোল্ডারেই তোমার পুরো OpenCode সেটআপের ব্যাকআপ থাকবে।
OpenCode, কনফিগ, এজেন্ট, নিয়ম বা ফাস্ট-টুল কিছু ডিলিট হয়ে গেলে এই গাইড ফলো করে সব ফিরিয়ে আনতে পারবে।

---

## ১) ব্যাকআপে কী কী থাকে

| কী | কোন ফাইল/ফোল্ডার |
|---|---|
| মেইন কনফিগ | `~/.config/opencode/opencode.jsonc` |
| মিরর কনফিগ | `~/.config/opencode/config.json` |
| এজেন্ট (Zhi-Coder) | `~/.config/opencode/agents/zhi-coder.md` |
| সার্ভিস/টানেল সেটিং | `~/.config/opencode/service.json` ⚠️ sensitive |
| গ্লোবাল নিয়ম | `~/AGENTS.md` |
| শেল অ্যালিয়াস/লঞ্চার | `~/.bashrc` |
| ফাস্ট ফাইল টুলস | `/usr/local/bin/fastread`, `fastfile`, `fastgrep` |
| OpenCode বাইনারি (অপশনাল) | `~/.opencode/bin/opencode` |
| সেশন/অথ ডেটাবেস (অপশনাল) | `~/.local/share/opencode/opencode.db` |

⚠️ `service.json`-এ রিমোট অ্যাক্সেস পাসওয়ার্ড থাকে। ব্যাকআপ ফোল্ডার কারো সাথে শেয়ার করো না।

---

## ২) এখনই প্রথম ব্যাকআপ নাও

```bash
cd /home/opencode-backup
chmod +x backup.sh restore.sh
./backup.sh --with-binary
```

শুধু কনফিগ (হালকা) ব্যাকআপ:

```bash
./backup.sh
```

সেশন/অথ ডেটাবেসসহ পূর্ণ ব্যাকআপ (আগে সার্ভিস বন্ধ করো):

```bash
opencode service stop
cd /home/opencode-backup && ./backup.sh --all
opencode service start
```

আউটপুটে `Backup OK` দেখলে বুঝবে সব ঠিক আছে।

---

## ৩) OpenCode ডিলিট হয়ে গেলে — ধাপে ধাপে রিস্টোর

### ধাপ ১: টার্মিনাল খুলে ব্যাকআপ ফোল্ডারে যাও

```bash
cd /home/opencode-backup
ls -la
```

`files/` ফোল্ডার দেখা যাচ্ছে? তাহলে ব্যাকআপ ঠিক আছে।

### ধাপ ২: কনফিগ + এজেন্ট + নিয়ম + ফাস্ট টুলস ফিরাও

```bash
chmod +x restore.sh
./restore.sh
```

এটা নিজে থেকেই করে:
- `~/.config/opencode/` পুরোটা ফিরিয়ে দেয়
- `~/AGENTS.md` ফিরিয়ে দেয়
- `~/.bashrc` ফিরিয়ে দেয়
- `/usr/local/bin/`-এ `fastread`, `fastfile`, `fastgrep` বসায়
- ব্যাকআপে বাইনারি থাকলে `~/.opencode/bin/opencode`-ও বসায়

### ধাপ ৩: আগের চ্যাট/লগইন/মডেল অ্যাকাউন্ট ফিরাতে চাইলে

```bash
opencode service stop
cd /home/opencode-backup && ./restore.sh --with-data
opencode
```

### ধাপ ৪: শেল রিলোড

```bash
source ~/.bashrc
```

### ধাপ ৫: চেক করো

```bash
opencode --version
opencode
```

নতুন সেশনে জিজ্ঞেস করো: "তোমার নাম কী?" — উত্তর **Zhi-Coder** হলে এজেন্ট ঠিকভাবে ফিরেছে।

---

## ৪) যদি `opencode` কমান্ডই না পাওয়া যায়

আগে চেক করো বাইনারি আছে কি না:

```bash
ls -l ~/.opencode/bin/opencode
```

থাকলে PATH ঠিক করো:

```bash
export PATH="$HOME/.opencode/bin:$PATH"
source ~/.bashrc
```

না থাকলে ব্যাকআপ থেকে ফিরাও:

```bash
cd /home/opencode-backup
./restore.sh --binary-only
```

ব্যাকআপে বাইনারিও না থাকলে ইন্টারনেট দিয়ে ইনস্টল করো:

```bash
curl -fsSL https://opencode.ai/install | bash
export PATH="$HOME/.opencode/bin:$PATH"
```

এরপর আবার:

```bash
cd /home/opencode-backup && ./restore.sh
```

---

## ৫) মডেল/প্রোভাইডার আবার কানেক্ট করা

ডেটা ব্যাকআপ না থাকলে লগইন আবার করতে হবে:

```bash
opencode
```

তারপর ভিতরে:

```text
/connect      → প্রোভাইডার বেছে নিয়ে API key / login দাও
/models       → পছন্দের মডেল বেছে নাও
```

আগের মতো ফ্রি/পেইড সব মডেলেই একই ফাস্ট নিয়ম কাজ করবে, কারণ নিয়মগুলো এজেন্ট prompt + `AGENTS.md`-তে থাকে।

---

## ৬) ভবিষ্যতে ব্যাকআপ আপডেট করা

কনফিগ/এজেন্ট বদলালে মাঝে মাঝে আবার চালাও:

```bash
cd /home/opencode-backup && ./backup.sh --with-binary
```

পুরনো সেফটি কপি `.before-restore-*` ফোল্ডারে জমা থাকে; সমস্যা না হলে ওগুলো মুছে ফেলতে পারো।

---

## ৭) নিরাপদে অন্য জায়গায় কপি রাখো

পুরো ব্যাকআপ ফোল্ডার বা শুধু ছোট কনফিগ আর্কাইভটা এসডি কার্ড/ক্লাউডে রাখো:

```bash
# পূর্ণ ফোল্ডার (বাইনারিসহ)
cp -r /home/opencode-backup /sdcard/opencode-backup

# শুধু ছোট কনফিগ আর্কাইভ
cp /home/opencode-backup/opencode-config-*.tar.gz /sdcard/
```

> ফোন/ডিভাইস নষ্ট হলেও যাতে ফিরিয়ে আনতে পারো, তাই মাঝে মাঝে বাইরের কপি আপডেট করো।

---

## ৮) দরকারি সব পাথ এক নজরে

```text
~/.config/opencode/opencode.jsonc      → মেইন কনফিগ
~/.config/opencode/agents/zhi-coder.md → Zhi-Coder এজেন্ট
~/.config/opencode/service.json        → সার্ভিস/টানেল (sensitive)
~/AGENTS.md                            → গ্লোবাল নিয়ম
~/.bashrc                              → PATH + oc/ocp/ocn
/usr/local/bin/fastread|fastfile|fastgrep → ফাস্ট ফাইল টুলস
~/.opencode/bin/opencode               → OpenCode বাইনারি
~/.local/share/opencode/opencode.db    → সেশন/অথ ডেটাবেস
/home/opencode-backup/                 → এই ব্যাকআপ
```

---

## ৯) ট্রাবলশুটিং

| সমস্যা | সমাধান |
|---|---|
| `opencode: command not found` | `export PATH="$HOME/.opencode/bin:$PATH"` তারপর `source ~/.bashrc` |
| এজেন্ট `Zhi-Coder` দেখা যাচ্ছে না | `./restore.sh` চালাও, তারপর নতুন সেশন খোলো |
| ফাস্ট টুল `fastread: not found` | `./restore.sh` চালাও ( `/usr/local/bin`-এ বসাবে) |
| মডেল লিস্ট খালি | `/connect` দিয়ে আবার লগইন করো |
| রিস্টোরের পরও পুরনো আচরণ | OpenCode সার্ভিস রিস্টার্ট: `opencode service restart` |
| কনফিগ ভাঙা মনে হচ্ছে | `./restore.sh` আবার চালাও; আগের অবস্থা `.before-restore-*`-এ থাকবে |
