# Firebase Authentication untuk Build Scripts

Script build ini mendukung beberapa cara autentikasi Firebase agar Anda tidak perlu login berulang kali.

## Opsi 1: Environment Variable (Recommended)

### Cara Setup:

1. **Generate Firebase CI Token** (sekali saja):
```bash
firebase login:ci
```

2. **Simpan token** yang dihasilkan, lalu set sebagai environment variable:

```bash
# Option A: Set sementara untuk satu session
export FIREBASE_TOKEN="1//your-very-long-token-here"

# Option B: Simpan permanen di ~/.zshrc atau ~/.bashrc
echo 'export FIREBASE_TOKEN="1//your-very-long-token-here"' >> ~/.zshrc
source ~/.zshrc
```

3. **Jalankan build script** seperti biasa:
```bash
./scripts/build/deploy.sh dev
```

Script akan otomatis menggunakan `FIREBASE_TOKEN` jika tersedia.

---

## Opsi 2: Hardcode di Script (Tidak Disarankan untuk Security)

Edit [deploy.sh](deploy.sh) baris 44:

```bash
# Uncomment dan isi dengan token Anda
export FIREBASE_TOKEN="1//your-very-long-token-here"
```

⚠️ **WARNING**: Jangan commit file ini ke git jika menggunakan token hardcoded!

---

## Opsi 3: File Konfigurasi Lokal (Balanced Approach)

1. **Buat file `.firebase-token`** di root project:
```bash
echo "1//your-very-long-token-here" > .firebase-token
```

2. **Pastikan file ini di-ignore** (sudah otomatis di `.gitignore`):
```bash
# Add to .gitignore if not exists
echo ".firebase-token" >> .gitignore
```

3. **Load token di script** - tambahkan di deploy.sh sebelum line 883:
```bash
# Load Firebase token from file if exists
if [ -f "$PROJECT_ROOT/.firebase-token" ]; then
    export FIREBASE_TOKEN=$(cat "$PROJECT_ROOT/.firebase-token")
fi
```

---

## Opsi 4: Google Service Account (Production/CI-CD)

Untuk environment production atau CI/CD, gunakan Service Account:

1. **Download Service Account JSON** dari Google Cloud Console:
   - Go to: https://console.cloud.google.com/iam-admin/serviceaccounts
   - Select project: `ecommerce-dev-aa34c`
   - Create/download service account key

2. **Set environment variable**:
```bash
export GOOGLE_APPLICATION_CREDENTIALS="/path/to/service-account.json"
```

3. Firebase CLI akan otomatis menggunakan service account.

---

## Verifikasi Setup

Cek apakah Firebase sudah terotentikasi dengan benar:

```bash
# Jika menggunakan token
firebase projects:list --token "$FIREBASE_TOKEN"

# Jika menggunakan service account
firebase projects:list
```

---

## Multi-Project Workflow

Jika Anda sering bekerja dengan multiple Firebase projects:

### Setup Per-Project Token:
```bash
# Farmalite project
export FARMALITE_FIREBASE_TOKEN="1//token-for-flutter_template"

# Other project
export OTHER_PROJECT_TOKEN="1//token-for-other"

# Saat build Farmalite, set:
export FIREBASE_TOKEN="$FARMALITE_FIREBASE_TOKEN"
./scripts/build/deploy.sh dev
```

### Atau gunakan Firebase project alias:
```bash
# Switch project tanpa logout
firebase use ecommerce-dev-aa34c
./scripts/build/deploy.sh dev

# Switch ke project lain
firebase use other-project-id
# ... work on other project ...
```

---

## Troubleshooting

### Error: "Invalid authentication credentials"
- Token sudah expired, generate ulang dengan `firebase login:ci`

### Error: "User does not have permission"
- Pastikan akun Google yang digunakan memiliki akses ke project Firebase
- Cek di Firebase Console > Project Settings > Users and permissions

### Script masih minta login
- Verifikasi `FIREBASE_TOKEN` sudah di-set: `echo $FIREBASE_TOKEN`
- Cek apakah token valid: `firebase projects:list --token "$FIREBASE_TOKEN"`

---

## Security Best Practices

✅ **DO:**
- Gunakan environment variable
- Simpan token di file lokal yang di-ignore git
- Rotate token secara berkala
- Gunakan service account untuk CI/CD

❌ **DON'T:**
- Commit token ke git repository
- Share token via Slack/email/chat
- Hardcode token di script yang di-commit
- Gunakan personal token untuk production
