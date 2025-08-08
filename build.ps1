# Define the output directory
$outputDir = "dist"
$projectName = "AivChat"

# Clean the output directory
if (Test-Path $outputDir) {
    Remove-Item -Recurse -Force $outputDir
}
New-Item -ItemType Directory -Force -Path $outputDir

# Define the target platforms
$platforms = @{
    "win-x64"   = "windows"
    "linux-x64" = "linux"
    "osx-x64"   = "macos"
}

# Loop through each platform and build
foreach ($rid in $platforms.Keys) {
    $platformName = $platforms[$rid]
    $platformDir = Join-Path $outputDir $platformName

    Write-Host "Building for $platformName..."

    dotnet publish "AivChat/AivChat.csproj" -r $rid --self-contained true -p:PublishSingleFile=true -o $platformDir

    $zipFilePath = Join-Path $outputDir "$projectName-$platformName.zip"
    Compress-Archive -Path "$platformDir\*" -DestinationPath $zipFilePath -Force

    Remove-Item -Recurse -Force $platformDir
}

Write-Host "Build complete. Distribution files are in the $outputDir directory."
