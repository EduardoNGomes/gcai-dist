$Repo = "EduardoNGomes/gcai-binaries"
$File = "gcai-windows.exe"
$Url = "https://github.com/$Repo/releases/latest/download/$File"

$InstallPath = "$env:USERPROFILE\bin"
$Target = Join-Path $InstallPath "gcai.exe"

# Ensure install directory exists
if (!(Test-Path $InstallPath)) {
    Write-Output "Creating directory $InstallPath..."
    New-Item -ItemType Directory -Path $InstallPath | Out-Null
}

Write-Output "Downloading $File..."
Invoke-WebRequest -Uri $Url -OutFile $File -UseBasicParsing

if (Test-Path $Target) {
    Write-Output "Updating gcai..."
} else {
    Write-Output "Installing gcai in $InstallPath..."
}

Copy-Item $File $Target -Force
Remove-Item $File -Force
Write-Output "✔ Installation complete!"


# Add to PATH if missing
if (-not ($env:Path -like "*$InstallPath*")) {
    [Environment]::SetEnvironmentVariable(
        "Path",
        $env:Path + ";" + $InstallPath,
        [EnvironmentVariableTarget]::User
    )
    Write-Output "🔧 Added $InstallPath to PATH. Restart your terminal."
}

