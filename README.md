# Wine OpenGL Force Config

Force Wine to use **OpenGL** instead of Vulkan with a single command.

## 🚀 One-Line Install

```bash
curl -fsSL https://raw.githubusercontent.com/daflmpa/wine-opengl-config/main/install.sh | bash
```

Or with wget:
```bash
wget -qO- https://raw.githubusercontent.com/daflmpa/wine-opengl-config/main/install.sh | bash
```

## What it does

- ✅ Adds environment variables to `~/.bashrc` to force OpenGL
- ✅ Disables Vulkan, DXVK, VKD3D completely
- ✅ Installs `wine32:i386` if missing
- ✅ Persists across terminal sessions

## Environment variables set

| Variable | Purpose |
|----------|---------|
| `VK_ICD_FILENAMES=""` | Disable Vulkan ICD loader |
| `VK_DRIVER_FILES=""` | Disable Vulkan drivers |
| `WINE_VULKAN=0` | Tell Wine not to use Vulkan |
| `DXVK_HUD=0` | Disable DXVK HUD |
| `DXVK_CONFIG_FILE=""` | Disable custom DXVK config |
| `MESA_VK_DEVICE_SELECT=""` | Disable Mesa Vulkan device select |
| `VKD3D_CONFIG=force_host_memory_alloc` | VKD3D compatibility |
| `WINEDEBUG=-vulkan` | Suppress Vulkan debug output |

## Manual Install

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

## Verify

```bash
# Check variables are set
env | grep -E "VK_|WINE_|DXVK_|MESA_"

# Test Wine
wine --version
```

## 🙏 Contributors & Acknowledgments

- **daflmpa** - Creator & maintainer
- **NVIDIA AI** - Inspiration & AI assistance

---

*Made with ❤️ for the Wine/Linux gaming community*
