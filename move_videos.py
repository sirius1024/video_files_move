#!/usr/bin/env python3
# -*- coding: utf-8 -*-
"""
视频文件移动脚本
功能：遍历指定文件夹的所有子文件夹，将视频文件移动到当前目录
适用于：Windows 11
"""

import os
import shutil
from pathlib import Path

def is_video_file(filename):
    """判断文件是否为视频文件"""
    video_extensions = {
        '.mp4', '.avi', '.mkv', '.mov', '.wmv', '.flv', 
        '.webm', '.m4v', '.3gp', '.mpg', '.mpeg', 
        '.rm', '.rmvb', '.asf', '.divx', '.xvid'
    }
    return Path(filename).suffix.lower() in video_extensions

def get_unique_filename(target_dir, filename):
    """处理文件名冲突，生成唯一的文件名"""
    target_path = Path(target_dir) / filename
    if not target_path.exists():
        return str(target_path)
    
    # 如果文件已存在，添加数字后缀
    name_stem = target_path.stem
    suffix = target_path.suffix
    counter = 1
    
    while True:
        new_filename = f"{name_stem}_{counter}{suffix}"
        new_path = Path(target_dir) / new_filename
        if not new_path.exists():
            return str(new_path)
        counter += 1

def move_videos_from_folder(source_folder):
    """从指定文件夹移动所有视频文件到当前目录"""
    source_path = Path(source_folder)
    current_dir = Path.cwd()
    
    if not source_path.exists():
        print(f"错误：源文件夹 '{source_folder}' 不存在")
        return
    
    if not source_path.is_dir():
        print(f"错误：'{source_folder}' 不是一个文件夹")
        return
    
    # 统计变量
    first_level_folders = 0
    moved_videos = 0
    
    print(f"开始遍历文件夹: {source_path.absolute()}")
    print(f"目标目录: {current_dir.absolute()}")
    print("-" * 50)
    
    # 统计一级子文件夹数量
    try:
        for item in source_path.iterdir():
            if item.is_dir():
                first_level_folders += 1
    except PermissionError:
        print(f"警告：无法访问文件夹 {source_path}")
    
    # 遍历所有子文件夹和文件
    for root, dirs, files in os.walk(source_path):
        root_path = Path(root)
        
        # 跳过当前工作目录，避免移动到自己
        if root_path.resolve() == current_dir.resolve():
            continue
            
        print(f"正在处理文件夹: {root_path}")
        
        for file in files:
            if is_video_file(file):
                source_file = root_path / file
                
                try:
                    # 生成唯一的目标文件名
                    target_file = get_unique_filename(current_dir, file)
                    
                    # 移动文件
                    shutil.move(str(source_file), target_file)
                    moved_videos += 1
                    
                    print(f"  ✓ 已移动: {file} -> {Path(target_file).name}")
                    
                except Exception as e:
                    print(f"  ✗ 移动失败: {file} - {str(e)}")
    
    print("-" * 50)
    print(f"遍历完成！")
    print(f"一级子文件夹数量: {first_level_folders}")
    print(f"移动的视频文件数量: {moved_videos}")
    
    return first_level_folders, moved_videos

def main():
    """主函数"""
    print("视频文件移动工具")
    print("=" * 50)
    
    # 获取用户输入的源文件夹路径
    while True:
        source_folder = input("请输入要处理的文件夹路径（或按回车使用当前目录的子文件夹）: ").strip()
        
        if not source_folder:
            # 如果用户没有输入，使用当前目录
            source_folder = "."
        
        if os.path.exists(source_folder):
            break
        else:
            print(f"错误：路径 '{source_folder}' 不存在，请重新输入。")
    
    # 确认操作
    confirm = input(f"\n确认要将 '{os.path.abspath(source_folder)}' 中的所有视频文件移动到当前目录吗？(y/N): ")
    
    if confirm.lower() in ['y', 'yes', '是']:
        try:
            move_videos_from_folder(source_folder)
        except KeyboardInterrupt:
            print("\n操作被用户中断")
        except Exception as e:
            print(f"\n发生错误: {str(e)}")
    else:
        print("操作已取消")

if __name__ == "__main__":
    main()