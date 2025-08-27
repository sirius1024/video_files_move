# 使用示例

## 场景描述

假设你有一个文件夹结构如下：

```
C:\MyVideos\
├── Movies\
│   ├── Action\
│   │   ├── movie1.mp4
│   │   └── movie2.avi
│   └── Comedy\
│       └── funny_movie.mkv
├── TV Shows\
│   ├── Season1\
│   │   ├── episode1.mp4
│   │   └── episode2.mp4
│   └── Season2\
│       └── episode3.mkv
└── Personal\
    ├── vacation.mov
    └── birthday.wmv
```

## 使用方法

### 方法1：使用Python脚本

1. **直接运行Python脚本**：
   ```bash
   python move_videos.py
   ```

2. **或者双击批处理文件**：
   ```
   双击 run_python_script.bat
   ```

3. **按提示输入路径**：
   ```
   请输入要处理的文件夹路径（或按回车使用当前目录的子文件夹）: C:\MyVideos
   ```

4. **确认操作**：
   ```
   确认要将 'C:\MyVideos' 中的所有视频文件移动到当前目录吗？(y/N): y
   ```

### 方法2：使用PowerShell脚本

1. **交互式运行**：
   ```powershell
   .\move_videos.ps1
   ```

2. **直接指定路径**：
   ```powershell
   .\move_videos.ps1 -SourceFolder "C:\MyVideos"
   ```

3. **查看帮助**：
   ```powershell
   .\move_videos.ps1 -Help
   ```

## 预期结果

运行脚本后，所有视频文件将被移动到当前目录：

```
C:\Solo\video_files_move\
├── movie1.mp4
├── movie2.avi
├── funny_movie.mkv
├── episode1.mp4
├── episode2.mp4
├── episode3.mkv
├── vacation.mov
├── birthday.wmv
├── move_videos.py
├── move_videos.ps1
├── run_python_script.bat
└── README.md
```

## 输出示例

```
视频文件移动工具
==================================================
开始遍历文件夹: C:\MyVideos
目标目录: C:\Solo\video_files_move
--------------------------------------------------
正在处理文件夹: C:\MyVideos\Movies\Action
  ✓ 已移动: movie1.mp4 -> movie1.mp4
  ✓ 已移动: movie2.avi -> movie2.avi
正在处理文件夹: C:\MyVideos\Movies\Comedy
  ✓ 已移动: funny_movie.mkv -> funny_movie.mkv
正在处理文件夹: C:\MyVideos\TV Shows\Season1
  ✓ 已移动: episode1.mp4 -> episode1.mp4
  ✓ 已移动: episode2.mp4 -> episode2.mp4
正在处理文件夹: C:\MyVideos\TV Shows\Season2
  ✓ 已移动: episode3.mkv -> episode3.mkv
正在处理文件夹: C:\MyVideos\Personal
  ✓ 已移动: vacation.mov -> vacation.mov
  ✓ 已移动: birthday.wmv -> birthday.wmv
--------------------------------------------------
遍历完成！
一级子文件夹数量: 3
移动的视频文件数量: 8
```

## 文件名冲突处理

如果目标目录中已存在同名文件，脚本会自动添加数字后缀：

- `movie.mp4` -> `movie.mp4`（如果不存在）
- `movie.mp4` -> `movie_1.mp4`（如果已存在movie.mp4）
- `movie.mp4` -> `movie_2.mp4`（如果已存在movie.mp4和movie_1.mp4）

## 注意事项

1. **备份重要文件**：建议在操作前备份重要视频文件
2. **确认路径**：仔细检查输入的文件夹路径是否正确
3. **磁盘空间**：确保目标目录有足够空间存储所有视频文件
4. **权限检查**：确保对源文件夹和目标文件夹都有读写权限