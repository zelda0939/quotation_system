param(
    [Parameter(Mandatory=$true)]
    [string]$Commit1,

    [Parameter(Mandatory=$true)]
    [string]$Commit2,

    [string]$OutputDir = "."
)

# Sanitize commit names for file usage
$safeC1 = $Commit1 -replace '[\\/:]', '_'
$safeC2 = $Commit2 -replace '[\\/:]', '_'

$zipName = "diff_${safeC1}_${safeC2}.zip"
$outputZipPath = Join-Path $OutputDir $zipName

Write-Host "Analyzing differences between $Commit1 and $Commit2..."

# Get changed files
$diffFiles = git diff --name-only $Commit1 $Commit2
if (-not $diffFiles) {
    Write-Host "No differences found."
    exit 0
}

# Create temp directory
$tempDir = Join-Path $env:TEMP "git_diff_export_$(Get-Random)"
New-Item -ItemType Directory -Force -Path $tempDir | Out-Null

try {
    $count = 0
    foreach ($file in $diffFiles) {
        # Check if file exists (it might be deleted in the newer commit)
        # Note: We want the file content from the commit2 (or working dir if checking against HEAD)
        # But specifically, if we want to export "files changed", we usually want the file as it is *now* (or in C2).
        # If the file is deleted in C2, we can't export it.
        # Construct full path
        if (Test-Path $file) {
            $destPath = Join-Path $tempDir $file
            $destDir = Split-Path $destPath
            
            if (-not (Test-Path $destDir)) {
                New-Item -ItemType Directory -Force -Path $destDir | Out-Null
            }
            
            Copy-Item -Path $file -Destination $destPath
            $count++
        } else {
            Write-Warning "File '$file' does not exist (likely deleted), skipping."
        }
    }
    
    if ($count -eq 0) {
        Write-Warning "No files to export (all changes might be deletions)."
    } else {
        # Zip the directory
        if (Test-Path $outputZipPath) { Remove-Item $outputZipPath -Force }
        
        # Use Compress-Archive
        # Note: Compression might fail if path is too long or empty
        Compress-Archive -Path "$tempDir\*" -DestinationPath $outputZipPath
        
        Write-Host "Successfully exported $count files to: $outputZipPath"
    }

} finally {
    # Cleanup
    if (Test-Path $tempDir) {
        Remove-Item $tempDir -Recurse -Force
    }
}
