# TUXEDO AMD NPU Driver Installation Guide

## 🚀 Quick Installation (Recommended)

```bash
# 1. Extract the archive
tar -xzf tuxedo-amd-npu-driver-v1.0.tar.gz
cd tuxedo-amd-npu-driver

# 2. Run the installer
./install.sh

# 3. Verify installation
./verify_npu.sh
```

## 📋 Prerequisites Check

Before installation, ensure:
- ✅ TUXEDO laptop with AMD Ryzen AI processor (7040/8040/Strix series)
- ✅ Ubuntu 24.04 or TUXEDO OS 24.04
- ✅ Linux kernel 6.10+ (check with `uname -r`)
- ✅ At least 100MB free space in /opt
- ✅ sudo privileges

## 🔧 Manual Installation

If the automatic installer fails:

```bash
# 1. Install XRT base
sudo dpkg -i packages/xrt_*base.deb
sudo apt-get install -f

# 2. Install NPU driver
sudo dpkg -i packages/xrt_plugin*.deb
sudo apt-get install -f

# 3. Verify
lsmod | grep amdxdna
ls -la /dev/accel/accel0
```

## ⚡ Post-Installation

After successful installation:

1. **Test NPU functionality**:
   ```bash
   ./test_npu.sh
   ```

2. **Use XRT tools**:
   ```bash
   source /opt/xilinx/xrt/setup.sh
   xrt-smi examine
   ```

3. **Run AI workloads**: Your NPU is ready for acceleration!

## 🆘 Troubleshooting

If installation fails:

1. **Check kernel version**: Must be 6.10+
   ```bash
   uname -r
   ```

2. **Install missing dependencies**:
   ```bash
   sudo apt update
   sudo apt install dkms linux-headers-$(uname -r)
   ```

3. **Check secure boot**: May need to disable or sign modules

4. **View logs**:
   ```bash
   sudo dmesg | grep amdxdna
   journalctl -xe
   ```

## 📞 Support

- **GitHub Issues**: [Report bugs or issues]
- **TUXEDO Support**: Contact TUXEDO Computers support
- **Community**: Linux NPU community forums

---
*Developed by Dragonfire Technologies*  
*Tested on TUXEDO Hardware*