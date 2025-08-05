# AMD NPU Driver for TUXEDO OS / Ubuntu 24.04

This repository contains the AMD XDNA driver and XRT runtime for enabling the Neural Processing Unit (NPU) on AMD Ryzen AI processors.

## 📋 System Information

- **Laptop**: TUXEDO InfinityBook Pro AMD Gen10
- **CPU**: AMD Ryzen AI 9 HX 370 w/ Radeon 890M (Strix Point)
- **NPU**: AMD Strix/Krackan Neural Processing Unit
- **OS**: TUXEDO OS 24.04.2 LTS (Ubuntu-based)
- **Kernel**: 6.11.0-120029-tuxedo

## 🎯 Quick Start

### Install Pre-built Packages

If you just want to install the NPU driver:

```bash
cd scripts
./install_npu_driver.sh
```

### Build from Source

To build the driver from source:

```bash
cd scripts
./build_npu_driver.sh
./install_npu_driver.sh
```

### Test the NPU

```bash
cd scripts
./test_npu.sh
```

## 📁 Directory Structure

```
NPU/
├── src/                    # Source code
│   └── xdna-driver/       # AMD XDNA driver repository
├── packages/              # Built DEB packages
│   ├── xrt_*.deb         # XRT base packages
│   └── xrt_plugin*.deb   # XDNA driver plugin
├── scripts/              # Helper scripts
│   ├── build_npu_driver.sh    # Build driver from source
│   ├── install_npu_driver.sh  # Install driver packages
│   └── test_npu.sh           # Test NPU functionality
├── docs/                 # Documentation
├── tests/               # Test files
└── README.md           # This file
```

## 🔧 Prerequisites

### Hardware Requirements
- AMD Ryzen AI processor (7040, 8040, or newer series)
- BIOS with NPU enabled (TUXEDO laptops have it enabled by default)

### Software Requirements
- Ubuntu 24.04 or compatible (TUXEDO OS, Kubuntu, etc.)
- Linux kernel 6.10+ (6.11 recommended)
- Build dependencies (installed automatically by build script)

## 🚀 Installation Details

### Step 1: Build Dependencies

The build script automatically installs required packages:
- Development tools (gcc, g++, cmake, git)
- Boost libraries
- OpenCL headers
- Protocol buffers
- Python development packages
- DKMS for kernel module management

### Step 2: Build Process

1. **XRT Runtime**: Builds the Xilinx Runtime (XRT) base package
2. **XDNA Driver**: Builds the AMD NPU kernel driver with DKMS support
3. **Firmware**: Includes NPU firmware files

### Step 3: Installation

1. Installs XRT base package to `/opt/xilinx/xrt`
2. Installs XDNA kernel module via DKMS
3. Creates `/dev/accel/accel0` device node
4. Loads firmware to NPU

## 🔍 Verification

After installation, verify the NPU is working:

```bash
# Check kernel module
lsmod | grep amdxdna

# Check device node
ls -la /dev/accel/accel0

# Check NPU status
source /opt/xilinx/xrt/setup.sh
xrt-smi examine
```

Expected output:
```
Device(s) Present
|BDF             |Name       |
|----------------|-----------|
|[0000:66:00.1]  |NPU Strix  |
```

## 📊 NPU Specifications

- **Device ID**: 1022:17f0 (AMD Strix NPU)
- **Memory Regions**: Multiple allocated regions for NPU operations
- **IOMMU Group**: Properly isolated for security
- **Interface**: /dev/accel/accel0 (DRM accelerator device)

## 🛠️ Troubleshooting

### NPU Not Detected

1. Check BIOS settings (should be enabled on TUXEDO laptops)
2. Verify kernel version: `uname -r` (needs 6.10+)
3. Check PCI device: `lspci | grep -i neural`

### Driver Won't Build

1. Update system: `sudo apt update && sudo apt upgrade`
2. Install kernel headers: `sudo apt install linux-headers-$(uname -r)`
3. Check build logs in `src/xdna-driver/build/`

### Module Won't Load

1. Check dmesg: `sudo dmesg | grep amdxdna`
2. Rebuild DKMS: `sudo dkms autoinstall`
3. Check secure boot status (may need to sign module)

## 🔄 Rebuilding

To rebuild after kernel updates:

```bash
# Automatic via DKMS (should happen on kernel update)
sudo dkms autoinstall

# Manual rebuild
cd scripts
./build_npu_driver.sh
./install_npu_driver.sh
```

## 📚 Resources

- [AMD XDNA Driver GitHub](https://github.com/amd/xdna-driver)
- [Xilinx Runtime (XRT)](https://github.com/Xilinx/XRT)
- [AMD ROCm Documentation](https://rocm.docs.amd.com/)

## 📝 Notes

### Known Issues
- The XRT dependency script doesn't recognize TUXEDO OS by default (fixed in our build script)
- Some XRT tools are renamed (xbutil → xrt-smi)

### Performance Tips
- The NPU is optimized for AI inference workloads
- Not suitable for training models (use GPU for training)
- Best performance with quantized models (INT8/INT16)

## 🤝 Credits

This setup was completed on 2025-08-05 with assistance from Claude AI.
Driver development by AMD and Xilinx teams.

## 📄 License

The AMD XDNA driver is provided under AMD's licensing terms.
XRT is provided under Apache 2.0 license.
Scripts in this repository are provided as-is for convenience.