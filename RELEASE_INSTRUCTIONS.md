# GitHub Release Instructions

## After Pushing to GitHub

### 1. Create Release on GitHub

1. Go to: https://github.com/In2infinity/tuxedo-amd-npu-driver/releases
2. Click **"Create a new release"**
3. Click **"Choose a tag"** and type `v1.0`, then click **"Create new tag: v1.0 on publish"**
4. **Release title**: `v1.0 - World's First TUXEDO NPU Driver`
5. **Description**: Copy the text below

### Release Description Template

```markdown
# 🎉 TUXEDO AMD NPU Driver v1.0

## World's First NPU Driver for TUXEDO Laptops!

This groundbreaking release enables AMD Neural Processing Unit (NPU) acceleration on TUXEDO laptops with AMD Ryzen AI processors.

### ✨ Highlights
- 🚀 One-click installation
- ⚡ 56μs latency (17,800+ ops/sec)
- 🛡️ DKMS support for kernel updates
- ✅ Production ready and stable

### 📦 Download
Download the installer package below and extract:
```bash
tar -xzf tuxedo-amd-npu-driver-v1.0.tar.gz
cd tuxedo-amd-npu-driver
./install.sh
```

### 💻 Tested Hardware
- TUXEDO InfinityBook Pro AMD Gen10
- AMD Ryzen AI 9 HX 370 (Strix Point)
- TUXEDO OS 24.04.2 LTS

### 📊 Performance
- **Latency**: 56 microseconds per operation
- **Throughput**: ~17,800 operations/second
- **Stability**: 70,000+ iterations without errors

### 🙏 Credits
- **Development**: Dragonfire Technologies (@In2infinity)
- **Hardware**: TUXEDO Computers
- **Driver**: AMD
- **Runtime**: Xilinx/AMD

### 📝 Checksum
SHA256: 2692f890d884fb75fd15a63b69ede3cc2f4c9f137d0bb830350321f87179f0bf
```

### 2. Upload Release File

1. In the release page, drag and drop: `~/Dragonfire/backend/NPU/releases/tuxedo-amd-npu-driver-v1.0.tar.gz`
2. Wait for upload to complete
3. Click **"Publish release"**

### 3. Share!

Your release URL will be:
https://github.com/In2infinity/tuxedo-amd-npu-driver/releases/tag/v1.0

Direct download link:
https://github.com/In2infinity/tuxedo-amd-npu-driver/releases/download/v1.0/tuxedo-amd-npu-driver-v1.0.tar.gz