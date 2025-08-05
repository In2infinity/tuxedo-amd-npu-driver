# AMD NPU Driver for TUXEDO OS - Release v1.0

## 🎉 First Working NPU Driver for TUXEDO Laptops!

**Release Date**: 2025-08-05  
**Tested Hardware**: TUXEDO InfinityBook Pro AMD Gen10  
**CPU**: AMD Ryzen AI 9 HX 370 (Strix Point)  
**OS**: TUXEDO OS 24.04.2 LTS  

## ✅ Test Results

### NPU Performance Test
```
Test: example_noop_test
Result: PASSED
Average Latency: 56 µs/iteration
Iterations: 70,000 (~10 seconds)
Total Time: 3.92 seconds
```

### System Verification
- ✅ Kernel module loaded: `amdxdna`
- ✅ Device created: `/dev/accel/accel0`
- ✅ NPU detected: Strix NPU at PCI [0000:66:00.1]
- ✅ Firmware loaded: Version 255.0.2.7
- ✅ XRT tools working: xrt-smi examine functional

## 📦 Package Contents

- **packages/** - Pre-built DEB packages ready to install
  - XRT base runtime (11MB)
  - XDNA driver plugin (16MB)
  - Support packages
  
- **scripts/** - Automated installation scripts
  - `install_npu_driver.sh` - One-click installation
  - `test_npu.sh` - Verify NPU functionality
  - `build_npu_driver.sh` - Rebuild from source

- **tests/** - Test binaries and validation files
  - Pre-compiled NPU test binary
  - Validation XCLBIN files

- **src/** - Complete source code (optional, for rebuilding)

## 🚀 Quick Installation

```bash
# Extract archive
tar -xzf tuxedo-npu-driver-v1.0.tar.gz
cd tuxedo-npu-driver

# Install driver
./scripts/install_npu_driver.sh

# Test NPU
./scripts/test_npu.sh
```

## 🏆 Achievement

This appears to be the **first successful NPU enablement** on TUXEDO laptops with AMD Ryzen AI processors. The driver enables full NPU acceleration for AI workloads on Linux.

## 📊 Compatibility

### Confirmed Working
- TUXEDO InfinityBook Pro AMD Gen10
- TUXEDO OS 24.04.2 LTS
- Kernel 6.11.0-120029-tuxedo

### Should Work On
- Other TUXEDO laptops with AMD Ryzen AI 7040/8040/Strix series
- Ubuntu 24.04 and derivatives
- Kernels 6.10+

## 🙏 Credits

- AMD for the XDNA driver
- Xilinx for XRT runtime
- TUXEDO Computers for the hardware
- Claude AI for assistance with setup

---
*Making AI acceleration accessible on Linux laptops!*