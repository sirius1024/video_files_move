# Video File Mover Script (PowerShell Version)
# Function: Move all video files from subfolders to current directory
# Compatible with: Windows 11

param(
    [string]$SourceFolder = ".",
    [switch]$Help
)

# Show help information
if ($Help) {
    Write-Host "Video File Mover Tool (PowerShell Version)" -ForegroundColor Green
    Write-Host "Usage: .\move_videos.ps1 [-SourceFolder <path>] [-Help]"
    Write-Host ""
    Write-Host "Parameters:"
    Write-Host "  -SourceFolder  Source folder path to process (default: current directory)"
    Write-Host "  -Help          Show this help information"
    Write-Host ""
    Write-Host "Examples:"
    Write-Host "  .\move_videos.ps1"
    Write-Host "  .\move_videos.ps1 -SourceFolder 'C:\Videos'"
    exit
}

# Define video file extensions
$VideoExtensions = @(
    '.mp4', '.avi', '.mkv', '.mov', '.wmv', '.flv',
    '.webm', '.m4v', '.3gp', '.mpg', '.mpeg',
    '.rm', '.rmvb', '.asf', '.divx', '.xvid'
)

# Check if file is a video file
function Test-VideoFile {
    param([string]$FilePath)
    $extension = [System.IO.Path]::GetExtension($FilePath).ToLower()
    return $VideoExtensions -contains $extension
}

# Generate unique filename
function Get-UniqueFileName {
    param(
        [string]$TargetDir,
        [string]$FileName
    )
    
    $targetPath = Join-Path $TargetDir $FileName
    if (-not (Test-Path $targetPath)) {
        return $targetPath
    }
    
    $nameWithoutExt = [System.IO.Path]::GetFileNameWithoutExtension($FileName)
    $extension = [System.IO.Path]::GetExtension($FileName)
    $counter = 1
    
    do {
        $newFileName = "${nameWithoutExt}_${counter}${extension}"
        $targetPath = Join-Path $TargetDir $newFileName
        $counter++
    } while (Test-Path $targetPath)
    
    return $targetPath
}

# Main function
function Move-VideoFiles {
    param([string]$SourcePath)
    
    # Validate source path
    if (-not (Test-Path $SourcePath)) {
        Write-Error "Error: Source folder '$SourcePath' does not exist"
        return
    }
    
    if (-not (Test-Path $SourcePath -PathType Container)) {
        Write-Error "Error: '$SourcePath' is not a folder"
        return
    }
    
    $currentDir = Get-Location
    $sourceFullPath = Resolve-Path $SourcePath
    
    Write-Host "Video File Mover Tool" -ForegroundColor Green
    Write-Host ("=" * 50)
    Write-Host "Source folder: $sourceFullPath"
    Write-Host "Target directory: $currentDir"
    Write-Host ("-" * 50)
    
    # Statistics variables
    $firstLevelFolders = 0
    $movedVideos = 0
    
    try {
        # Count first-level subfolders
        $firstLevelFolders = (Get-ChildItem -Path $SourcePath -Directory | Measure-Object).Count
        
        # Get all video files
        $allFiles = Get-ChildItem -Path $SourcePath -Recurse -File
        
        foreach ($file in $allFiles) {
            # Skip files in current working directory
            if ($file.DirectoryName -eq $currentDir.Path) {
                continue
            }
            
            if (Test-VideoFile $file.FullName) {
                try {
                    Write-Host "Processing: $($file.FullName)" -ForegroundColor Yellow
                    
                    # Generate unique target filename
                    $targetFile = Get-UniqueFileName $currentDir.Path $file.Name
                    
                    # Move file
                    Move-Item -Path $file.FullName -Destination $targetFile -Force
                    $movedVideos++
                    
                    $targetFileName = Split-Path $targetFile -Leaf
                    Write-Host "  Success: $($file.Name) -> $targetFileName" -ForegroundColor Green
                }
                catch {
                    Write-Host "  Failed: $($file.Name) - $($_.Exception.Message)" -ForegroundColor Red
                }
            }
        }
    }
    catch {
        Write-Error "Error occurred during processing: $($_.Exception.Message)"
        return
    }
    
    Write-Host ("-" * 50)
    Write-Host "Processing completed!" -ForegroundColor Green
    Write-Host "First-level subfolders: $firstLevelFolders" -ForegroundColor Cyan
    Write-Host "Moved video files: $movedVideos" -ForegroundColor Cyan
    
    return @{
        FirstLevelFolders = $firstLevelFolders
        MovedVideos = $movedVideos
    }
}

# Main program entry
try {
    # If no source folder specified, ask user
    if ($SourceFolder -eq ".") {
        $userInput = Read-Host "Enter folder path to process (press Enter for current directory)"
        if ($userInput.Trim() -ne "") {
            $SourceFolder = $userInput.Trim()
        }
    }
    
    # Confirm operation
    $sourceFullPath = Resolve-Path $SourceFolder -ErrorAction SilentlyContinue
    if (-not $sourceFullPath) {
        Write-Error "Error: Path '$SourceFolder' does not exist"
        exit 1
    }
    
    $confirm = Read-Host "Confirm moving all video files from '$sourceFullPath' to current directory? (y/N)"
    
    if ($confirm -match '^[yY]([eE][sS])?$') {
        $result = Move-VideoFiles $SourceFolder
        
        if ($result) {
            Write-Host ""
            Write-Host "Operation completed!" -ForegroundColor Green
        }
    }
    else {
        Write-Host "Operation cancelled" -ForegroundColor Yellow
    }
}
catch {
    Write-Error "Error occurred: $($_.Exception.Message)"
    exit 1
}