$ErrorActionPreference = 'Stop'

$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$bundleDir = Split-Path -Parent $scriptDir
$templatePath = Join-Path $bundleDir 'boardmanager.template.json'
$outputPath = Join-Path $bundleDir 'boardmanager.json'

if ($env:BUNDLE_ROOT_URI) {
    $bundleUri = $env:BUNDLE_ROOT_URI.TrimEnd('/')
} else {
    $resolvedBundle = (Resolve-Path -LiteralPath $bundleDir).Path
    $bundleUri = ([Uri]::new($resolvedBundle + [IO.Path]::DirectorySeparatorChar)).AbsoluteUri.TrimEnd('/')
}

$template = [IO.File]::ReadAllText($templatePath, [Text.Encoding]::UTF8)
$output = $template.Replace('__BUNDLE_ROOT_URI__', $bundleUri)

$utf8NoBom = [Text.UTF8Encoding]::new($false)
[IO.File]::WriteAllText($outputPath, $output, $utf8NoBom)

Write-Host "boardmanager: $outputPath"
Write-Host "bundleUri: $bundleUri"
