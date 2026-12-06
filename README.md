<p align="center">
  <img src="assets/banner.svg" alt="Wine OpenGL Force Config" width="100%">
</p>

<p align="center">
  <a href="https://github.com/daflmpa/wine-opengl-config"><img src="https://img.shields.io/github/stars/daflmpa/wine-opengl-config?style=for-the-badge&logo=github&color=58a6ff" alt="Stars"></a>
  <a href="https://github.com/daflmpa/wine-opengl-config/fork"><img src="https://img.shields.io/github/forks/daflmpa/wine-opengl-config?style=for-the-badge&logo=github&color=3fb950" alt="Forks"></a>
  <a href="https://github.com/daflmpa/wine-opengl-config/issues"><img src="https://img.shields.io/github/issues/daflmpa/wine-opengl-config?style=for-the-badge&logo=github&color=f85149" alt="Issues"></a>
  <a href="https://github.com/daflmpa/wine-opengl-config/blob/master/LICENSE"><img src="https://img.shields.io/github/license/daflmpa/wine-opengl-config?style=for-the-badge&color=white" alt="License"></a>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Linux-FCC624?style=for-the-badge&logo=linux&logoColor=black" alt="Linux">
  <img src="https://img.shields.io/badge/OpenGL-5586A4?style=for-the-badge&logo=opengl&logoColor=white" alt="OpenGL">
  <img src="https://img.shields.io/badge/Wine-58a6ff?style=for-the-badge&logo=wine&logoColor=white" alt="Wine">
  <img src="https://img.shields.io/badge/Gaming-a371f7?style=for-the-badge&logo=steam&logoColor=white" alt="Gaming">
  <img src="https://img.shields.io/badge/Vulkan-Disabled-f85149?style=for-the-badge&logo=vulkan&logoColor=white" alt="Vulkan Disabled">
  <img src="https://img.shields.io/badge/DXVK-Disabled-f85149?style=for-the-badge&logo=dxvk&logoColor=white" alt="DXVK Disabled">
  <img src="https://img.shields.io/badge/VKD3D-Disabled-f85149?style=for-the-badge" alt="VKD3D Disabled">
  <img src="https://img.shields.io/badge/Mesa-3fb950?style=for-the-badge&logo=mesa&logoColor=white" alt="Mesa">
  <img src="https://img.shields.io/badge/Bash-4EAA25?style=for-the-badge&logo=gnubash&logoColor=white" alt="Bash">
  <img src="https://img.shields.io/badge/Script-1f6feb?style=for-the-badge&logo=script&logoColor=white" alt="Script">
</p>

<p align="center">
  <img src="https://img.shields.io/badge/NVIDIA-76B900?style=for-the-badge&logo=nvidia&logoColor=white" alt="NVIDIA">
  <img src="https://img.shields.io/badge/AMD-ED1C24?style=for-the-badge&logo=amd&logoColor=white" alt="AMD">
  <img src="https://img.shields.io/badge/Intel-0071C5?style=for-the-badge&logo=intel&logoColor=white" alt="Intel">
</p>

---

# 🍷 Wine OpenGL Force Config

> **Force Wine to use OpenGL instead of Vulkan with a single command.**

Perfect for Linux gamers who want stable, compatible Wine performance without Vulkan driver issues.

## 🚀 One-Line Install

```bash
curl -fsSL https://raw.githubusercontent.com/daflmpa/wine-opengl-config/master/install.sh | bash
```

Or with `wget`:
```bash
wget -qO- https://raw.githubusercontent.com/daflmpa/wine-opengl-config/master/install.sh | bash
```

## 📸 How It Works

### Architecture Overview
<p align="center">
  <img src="assets/architecture.svg" alt="Architecture Diagram" width="100%">
</p>

### Before vs After
<p align="center">
  <img src="assets/comparison.svg" alt="Before vs After Comparison" width="100%">
</p>

## ✨ What It Does

- ✅ **Adds environment variables** to `~/.bashrc` to force OpenGL rendering
- ✅ **Disables Vulkan, DXVK, VKD3D** completely at the environment level
- ✅ **Installs `wine32:i386`** if missing (required for 32-bit Windows apps)
- ✅ **Persists across terminal sessions** - set once, works forever
- ✅ **Works on all GPUs** - NVIDIA, AMD, Intel (Mesa drivers)

## 🔧 Environment Variables Set

| Variable | Purpose |
|----------|---------|
| `VK_ICD_FILENAMES=""` | Disable Vulkan ICD loader |
| `VK_DRIVER_FILES=""` | Disable Vulkan drivers |
| `WINE_VULKAN=0` | Tell Wine not to use Vulkan |
| `DXVK_HUD=0` | Disable DXVK HUD |
| `DXVK_CONFIG_FILE=""` | Disable custom DXVK config |
| `MESA_VK_DEVICE_SELECT=""` | Disable Mesa Vulkan device select |
| `MESA_VK_DEVICE_SELECT_FORCE_DEFAULT_DEVICE=1` | Force default device |
| `VKD3D_CONFIG=force_host_memory_alloc` | VKD3D compatibility mode |
| `WINEDEBUG=-vulkan` | Suppress Vulkan debug output |

## 📦 Manual Install

If you prefer manual setup, add this to your `~/.bashrc`:

```bash
# Wine: Force OpenGL, disable Vulkan
export VK_ICD_FILENAMES=""
export VK_DRIVER_FILES=""
export WINE_VULKAN=0
export DXVK_HUD=0
export DXVK_CONFIG_FILE=""
export MESA_VK_DEVICE_SELECT=""
export MESA_VK_DEVICE_SELECT_FORCE_DEFAULT_DEVICE=1
export VKD3D_CONFIG=force_host_memory_alloc
export WINEDEBUG=-vulkan
```

Then run:
```bash
source ~/.bashrc
sudo apt-get install -y wine32:i386  # if not installed
```

## ✅ Verify Installation

```bash
# Check variables are set
env | grep -E "VK_|WINE_|DXVK_|MESA_"

# Test Wine
wine --version

# Run any Windows app
wine program.exe
```

## 🎮 Supported Scenarios

| Scenario | Works? |
|----------|--------|
| Steam Proton games | ✅ Yes |
| Lutris / Bottles | ✅ Yes |
| Direct .exe execution | ✅ Yes |
| 32-bit Windows apps | ✅ Yes (wine32 installed) |
| 64-bit Windows apps | ✅ Yes |
| DXVK/VKD3D games | ✅ Redirected to OpenGL |
| NVIDIA proprietary drivers | ✅ Yes |
| AMD Mesa drivers | ✅ Yes |
| Intel Mesa drivers | ✅ Yes |

## 🙏 Contributors & Acknowledgments

- **daflmpa** - Creator & maintainer
- **NVIDIA AI** - Inspiration & AI assistance

---

<p align="center">
  <strong>Made with ❤️ for the Wine/Linux gaming community</strong><br>
  <a href="https://github.com/daflmpa/wine-opengl-config">⭐ Star this repo</a> • 
  <a href="https://github.com/daflmpa/wine-opengl-config/issues">🐛 Report Issues</a> • 
  <a href="https://github.com/daflmpa/wine-opengl-config/fork">🍴 Fork</a>
</p>

<p align="center">
  <sub>Tags: linux • opengl • wine • gaming • vulkan • dxvk • vkd3d • mesa • bash • script • nvidia • amd • intel</sub>
</p>