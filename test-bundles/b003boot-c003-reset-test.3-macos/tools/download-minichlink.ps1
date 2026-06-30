$ErrorActionPreference = 'Stop'

$version = 'b003boot-c003-reset-test.1'
$archiveName = "minichlink-$version-windows-x86_64.zip"
$expectedSha256 = '23729cd80436242b5e7196a78b8191ed219155a9499ef1fb269987f8c544bebe'
$url = "https://github.com/lopple/ch32fun/releases/download/$version/$archiveName"

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$archivePath = Join-Path $scriptDir $archiveName
$extractRoot = Join-Path $scriptDir "minichlink-$version-windows-x86_64"

Write-Host "Downloading $url"
Invoke-WebRequest -Uri $url -OutFile $archivePath

$actualSha256 = (Get-FileHash -LiteralPath $archivePath -Algorithm SHA256).Hash.ToLowerInvariant()
Write-Host "sha256=$actualSha256"
if ($actualSha256 -ne $expectedSha256) {
    throw "SHA256 mismatch. Expected $expectedSha256"
}

if (Test-Path -LiteralPath $extractRoot) {
    Remove-Item -LiteralPath $extractRoot -Recurse -Force
}

Expand-Archive -LiteralPath $archivePath -DestinationPath $scriptDir -Force

$nestedRoot = Join-Path $scriptDir "minichlink-$version-windows-x86_64"
$exePath = Join-Path $nestedRoot 'bin\minichlink.exe'
if (-not (Test-Path -LiteralPath $exePath)) {
    throw "minichlink.exe was not found after extraction: $exePath"
}

Write-Host "minichlink: $exePath"
Write-Host "Download and extraction completed."

