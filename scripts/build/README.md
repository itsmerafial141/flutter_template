# Build Scripts

Automated build and deployment scripts untuk Farmalite E-commerce Mobile App.

## 🚀 Quick Start

### Build & Deploy (Cara Cepat)

```bash
# Interactive mode
./scripts/build/quick-deploy.sh

# Direct mode
./scripts/build/deploy.sh dev              # Development build
./scripts/build/deploy.sh staging          # Staging build
./scripts/build/deploy.sh production       # Production build
```

### Build Options

```bash
# Debug build tanpa upload
./scripts/build/deploy.sh dev --debug --no-firebase

# Release build dengan custom options
./scripts/build/deploy.sh staging --clean --obfuscate

# Keep build number (tidak auto-increment)
./scripts/build/deploy.sh production --keep-build
```

## 🔑 Firebase Authentication Setup

**Untuk menghindari login berulang kali**, setup Firebase token sekali saja:

### Cara Termudah (Recommended):

```bash
# Jalankan script setup interaktif
./scripts/build/setup-firebase-token.sh
```

Script ini akan:
- ✅ Generate Firebase CI token otomatis
- ✅ Simpan token ke file `.firebase-token`
- ✅ Test token validity
- ✅ Auto-load di build scripts

### Cara Manual:

```bash
# 1. Generate token
firebase login:ci

# 2. Simpan token ke file
echo "1//your-token-here" > .firebase-token

# 3. Done! Build script akan otomatis pakai token ini
./scripts/build/deploy.sh dev
```

### Multi-Project Workflow:

Jika Anda kerja dengan multiple Firebase projects:

```bash
# Setup Farmalite token
echo "1//flutter_template-token" > .firebase-token

# Saat mau switch ke project lain, rename file
mv .firebase-token .firebase-token.flutter_template
echo "1//other-project-token" > .firebase-token

# Switch balik
mv .firebase-token .firebase-token.other
mv .firebase-token.flutter_template .firebase-token
```

**Atau gunakan environment variable:**

```bash
# Set di ~/.zshrc untuk permanent
export FIREBASE_TOKEN="1//your-token-here"

# Atau set sementara per session
export FIREBASE_TOKEN="1//flutter_template-token"
./scripts/build/deploy.sh dev
```

📖 **Dokumentasi lengkap**: [FIREBASE_AUTH.md](FIREBASE_AUTH.md)

## 📋 Available Scripts

| Script | Deskripsi |
|--------|-----------|
| `deploy.sh` | Main deployment script dengan full control |
| `quick-deploy.sh` | Interactive deployment dengan guided prompts |
| `setup-firebase-token.sh` | Setup Firebase authentication token |
| `firebase-config.sh` | Firebase project configuration |

## 🔧 Configuration

Build settings dapat dikonfigurasi di [build.yaml](build.yaml):

```yaml
defaults:
  setup:
    build_mode: release
    upload: true
    auto_increment: true
    clean: true
    obfuscate: true

environments:
  dev:
    app_id: "1:103612487509:android:3da157afb60a6d501d41dc"
    group: "internal-testers"
    setup:
      upload: true

  staging:
    app_id: "TODO_UPDATE_APP_ID"
    group: "qa-team"

  production:
    app_id: "TODO_UPDATE_APP_ID"
    group: "release-team"
    setup:
      obfuscate: true
```

## 📱 Build Artifacts

Setelah build, APK tersimpan di:

```
build/app/outputs/apk/
├── dev/
│   ├── debug/
│   │   └── app-dev-debug.apk
│   └── release/
│       └── app-dev-release.apk
├── staging/
│   └── release/
│       └── app-staging-release.apk
└── production/
    └── release/
        └── app-production-release.apk
```

## 🔍 Troubleshooting

### Firebase Upload Error

**Problem**: Upload gagal dengan error "Invalid authentication credentials"

**Solution**:
```bash
# 1. Setup ulang token
./scripts/build/setup-firebase-token.sh

# 2. Atau manual login
firebase login
```

### Build Number Conflict

**Problem**: Build number tidak increment otomatis

**Solution**:
```bash
# Pastikan flag --auto-increment (default: true)
./scripts/build/deploy.sh dev --auto-increment
```

### ProGuard Mapping Not Uploaded

**Problem**: Sentry tidak dapat deobfuscate crash reports

**Solution**:
```bash
# 1. Cek mapping file generated
ls build/app/outputs/mapping/devRelease/

# 2. Manual upload jika diperlukan
cd android
./gradlew :app:uploadSentryProguardMappingsDevRelease
```

## 🎯 Best Practices

1. **Development**:
   - Use `dev` flavor with `--debug` untuk testing cepat
   - Skip upload jika tidak perlu: `--no-firebase`

2. **Staging**:
   - Always use `release` mode
   - Upload ke Firebase untuk QA testing
   - Enable obfuscation

3. **Production**:
   - Double-check version number
   - Always enable obfuscation
   - Review release notes sebelum upload
   - Tag release di Git

## 📚 Additional Resources

- [Firebase Auth Documentation](FIREBASE_AUTH.md) - Detailed authentication setup
- [Build YAML Configuration](build.yaml) - Build settings per environment
- [Main Project Docs](../../CLAUDE.md) - Overall project documentation

## 🆘 Need Help?

```bash
# Show help
./scripts/build/deploy.sh --help

# Check Firebase status
./scripts/build/setup-firebase-token.sh
# → Pilih opsi 3: "Cek status authentication"

# Test Firebase connection
firebase projects:list
```
