# WebM to MP4 Converter for Nautilus

> Convert WebM screencasts to MP4 directly from Ubuntu's file explorer - Perfect for WhatsApp and social media!

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Ubuntu](https://img.shields.io/badge/Ubuntu-22.04%2B-orange.svg)](https://ubuntu.com/)
[![FFmpeg](https://img.shields.io/badge/FFmpeg-required-green.svg)](https://ffmpeg.org/)

## 🎯 Motivation

**The Problem**: Ubuntu's built-in screen recorder (GNOME Screenshot/Screencast) saves videos in **WebM format** by default. However, most messaging apps like **WhatsApp**, **Telegram**, and social media platforms work better with **MP4 format**.

**Current Workflow** (annoying):
1. Record screencast → saves as `.webm`
2. Open terminal
3. Run `ffmpeg -i video.webm video.mp4`
4. Wait for conversion
5. Find the converted file
6. Finally send to WhatsApp

**With This Tool** (easy):
1. Record screencast → saves as `.webm`
2. Right-click → Scripts → **Convert to MP4**
3. Done! Send to WhatsApp immediately

## ✨ Features

- ✅ **One-click conversion** from file explorer context menu
- ✅ **WhatsApp/Instagram/Facebook compatible** (faststart enabled)
- ✅ **Batch processing** - convert multiple files at once
- ✅ **Smart naming** - never overwrites existing files
- ✅ **Desktop notifications** - know when conversion is done
- ✅ **Optimized output** - smaller files with good quality
- ✅ **Automatic fixes** - handles odd resolutions and frame rates

## 📦 Installation

### Quick Install (Recommended)

```bash
# Clone the repository
git clone https://github.com/YOUR_USERNAME/webm-to-mp4-nautilus.git
cd webm-to-mp4-nautilus

# Run the installer
chmod +x install.sh
./install.sh
```

### Manual Installation

1. **Install dependencies** (if not already installed):
   ```bash
   sudo apt update
   sudo apt install ffmpeg libnotify-bin
   ```

2. **Create scripts directory**:
   ```bash
   mkdir -p ~/.local/share/nautilus/scripts/
   ```

3. **Copy the script**:
   ```bash
   cp scripts/convert-to-mp4 ~/.local/share/nautilus/scripts/"Convert to MP4"
   chmod +x ~/.local/share/nautilus/scripts/"Convert to MP4"
   ```

4. **Restart Nautilus**:
   ```bash
   nautilus -q
   ```

## 🚀 Usage

1. **Record a screencast** (Press `Ctrl+Alt+Shift+R` in GNOME)
2. **Navigate to** your Videos/Screencasts folder
3. **Right-click** on any `.webm` file(s)
4. **Select**: `Scripts → Convert to MP4`
5. **Wait for notification** - conversion complete!

The MP4 file will be created in the same directory with a unique name.

### Batch Conversion

Select multiple `.webm` files, right-click, and choose `Convert to MP4`. All files will be converted automatically.

## ⚙️ Technical Details

The script uses these FFmpeg settings for optimal compatibility:

```bash
ffmpeg -i input.webm \
  -vf "scale=trunc(iw/2)*2:trunc(ih/2)*2" \  # Fix odd dimensions
  -c:v libx264 \                              # H.264 video codec
  -crf 23 \                                   # Balanced quality
  -preset medium \                            # Encoding speed
  -r 30 \                                     # 30 fps (standard)
  -pix_fmt yuv420p \                          # Universal compatibility
  -movflags +faststart \                      # Enable streaming (WhatsApp!)
  -max_muxing_queue_size 9999 \               # Prevent buffer issues
  output.mp4
```

### Why These Settings?

| Parameter | Purpose |
|-----------|---------|
| `scale=trunc(iw/2)*2:trunc(ih/2)*2` | H.264 requires even dimensions. This auto-fixes odd resolutions (e.g., 1920x1081 → 1920x1080) |
| `-r 30` | Sets consistent 30 fps frame rate. Fixes screencasts with incorrect metadata |
| `-pix_fmt yuv420p` | Maximum compatibility with all players and platforms |
| `-movflags +faststart` | **CRITICAL** for WhatsApp/streaming. Moves metadata to file start for instant preview |
| `-crf 23` | Constant Rate Factor - balance between quality and file size |

## 🔧 Customization

Edit `~/.local/share/nautilus/scripts/"Convert to MP4"` to customize:

### Change Quality

```bash
# Better quality (larger files):
-crf 18

# Smaller files (lower quality):
-crf 28
```

### Change Frame Rate

```bash
# For 60 fps videos (gaming/smooth recordings):
-r 60

# For smaller files (24 fps - cinema standard):
-r 24
```

### Change Encoding Speed

```bash
# Faster conversion (larger files):
-preset faster  # or: fast, veryfast, ultrafast

# Slower conversion (smaller files):
-preset slower  # or: slow, veryslow
```

## 🐛 Troubleshooting

### "Scripts" menu doesn't appear

**Solution**: Restart Nautilus
```bash
nautilus -q
```

### Video doesn't play or WhatsApp rejects it

**Cause**: Old version of script without `-movflags +faststart`

**Solution**: Reinstall the script or fix existing MP4:
```bash
ffmpeg -i broken.mp4 -c copy -movflags +faststart fixed.mp4
```

### Conversion fails

1. **Check FFmpeg installation**:
   ```bash
   ffmpeg -version
   ```

2. **Install if missing**:
   ```bash
   sudo apt install ffmpeg
   ```

3. **Check error log**:
   ```bash
   cat ~/.webm-converter-errors.log
   ```

### File size too large

**Cause**: Incorrect frame rate detection

**Solution**: Manually specify frame rate in the script. Change `-r 30` to match your source video's actual frame rate.

## 📝 Changelog

### Version 1.1 (2025-10-31)
- ✅ Fixed WhatsApp compatibility with `-movflags +faststart`
- ✅ Added frame rate correction (`-r 30`)
- ✅ Fixed odd resolution handling
- ✅ Added pixel format specification for maximum compatibility
- ✅ Reduced file sizes significantly (e.g., 5MB → 339KB for 10s screencast)

### Version 1.0 (2025-10-31)
- Initial release
- Basic WebM to MP4 conversion
- Context menu integration

## 🤝 Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

### Ideas for Contributions
- [ ] Quality selection dialog before conversion
- [ ] Progress bar during conversion
- [ ] Audio extraction option
- [ ] Support for other input formats (AVI, MOV, etc.)
- [ ] Configurable output directory
- [ ] Preset profiles (WhatsApp, YouTube, High Quality, etc.)

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Credits

- Built with [FFmpeg](https://ffmpeg.org/)
- Inspired by the daily frustration of converting screencasts for WhatsApp
- Created with [Claude Code](https://claude.com/claude-code)

## ⭐ Star This Repo!

If this tool saved you time, please consider giving it a star! It helps others discover the project.

---

**Made with ❤️ for Ubuntu users tired of manual video conversion**
