# 视频文件移动工具

这个工具包含了三个脚本，用于在Windows 11环境下遍历文件夹并将所有视频文件移动到当前目录。

## 功能特性

- 🔍 递归遍历指定文件夹的所有子文件夹
- 📹 识别常见视频格式（mp4, avi, mkv, mov, wmv, flv, webm, m4v, 3gp, mpg, mpeg, rm, rmvb, asf, divx, xvid）
- 📁 将所有视频文件移动到当前目录
- 🔢 统计一级子文件夹数量和移动的视频文件数量
- ⚠️ 自动处理文件名冲突（添加数字后缀）
- 🛡️ 安全确认机制，避免误操作

## 脚本说明

### 1. Python版本 (`move_videos.py`)

**特点：**
- 跨平台兼容性好
- 详细的错误处理
- 交互式用户界面
- 支持中文路径和文件名

**使用方法：**
```bash
# 直接运行
python move_videos.py

# 或者双击运行批处理文件
run_python_script.bat
```

### 2. PowerShell版本 (`move_videos.ps1`)

**特点：**
- Windows原生支持
- 命令行参数支持
- 彩色输出
- 更好的Windows集成

**使用方法：**
```powershell
# 交互式运行
.\move_videos.ps1

# 指定源文件夹
.\move_videos.ps1 -SourceFolder "C:\Videos"

# 显示帮助
.\move_videos.ps1 -Help
```

**注意：** 如果遇到执行策略限制，请以管理员身份运行PowerShell并执行：
```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### 3. 批处理文件 (`run_python_script.bat`)

**特点：**
- 一键运行Python脚本
- 自动设置UTF-8编码
- 运行完成后暂停，方便查看结果

**使用方法：**
- 双击 `run_python_script.bat` 文件即可

## 使用步骤

1. **选择脚本**：根据你的偏好选择Python版本或PowerShell版本
2. **运行脚本**：
   - Python版本：运行 `python move_videos.py` 或双击 `run_python_script.bat`
   - PowerShell版本：运行 `.\move_videos.ps1`
3. **输入路径**：按提示输入要处理的文件夹路径（或按回车使用当前目录）
4. **确认操作**：确认要移动视频文件到当前目录
5. **查看结果**：脚本会显示处理进度和最终统计结果

## 支持的视频格式

- `.mp4` - MPEG-4视频
- `.avi` - Audio Video Interleave
- `.mkv` - Matroska视频
- `.mov` - QuickTime视频
- `.wmv` - Windows Media Video
- `.flv` - Flash视频
- `.webm` - WebM视频
- `.m4v` - iTunes视频
- `.3gp` - 3GPP视频
- `.mpg/.mpeg` - MPEG视频
- `.rm/.rmvb` - RealMedia视频
- `.asf` - Advanced Systems Format
- `.divx/.xvid` - DivX/Xvid编码视频

## 安全特性

- ✅ 操作前需要用户确认
- ✅ 自动处理文件名冲突
- ✅ 跳过当前工作目录，避免循环移动
- ✅ 详细的错误处理和提示
- ✅ 支持中断操作（Ctrl+C）

## 注意事项

1. **备份重要文件**：建议在操作前备份重要的视频文件
2. **权限要求**：确保对源文件夹和目标文件夹有读写权限
3. **磁盘空间**：确保目标目录有足够的磁盘空间
4. **文件占用**：确保要移动的视频文件没有被其他程序占用
5. **路径长度**：Windows对文件路径长度有限制，超长路径可能导致操作失败

## 故障排除

### Python脚本问题
- **Python未安装**：请安装Python 3.6或更高版本
- **编码问题**：脚本已设置UTF-8编码，支持中文路径

### PowerShell脚本问题
- **执行策略限制**：运行 `Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser`
- **权限不足**：以管理员身份运行PowerShell

### 通用问题
- **文件被占用**：关闭正在使用视频文件的程序
- **权限不足**：确保对文件夹有读写权限
- **磁盘空间不足**：清理目标目录或选择其他位置

## 示例输出

```
视频文件移动工具
==================================================
开始遍历文件夹: C:\Users\Username\Videos
目标目录: C:\Solo\video_files_move
--------------------------------------------------
正在处理文件夹: C:\Users\Username\Videos\Movies
  ✓ 已移动: movie1.mp4 -> movie1.mp4
  ✓ 已移动: movie2.avi -> movie2.avi
正在处理文件夹: C:\Users\Username\Videos\TV Shows\Season1
  ✓ 已移动: episode1.mkv -> episode1.mkv
  ✓ 已移动: episode2.mkv -> episode2.mkv
--------------------------------------------------
遍历完成！
一级子文件夹数量: 3
移动的视频文件数量: 4
```

## 许可证

本工具为开源软件，可自由使用和修改。