$ErrorActionPreference = "Stop"

function Require-Setting([string]$Name, [string]$Value) {
    if ([string]::IsNullOrWhiteSpace($Value)) {
        throw "Missing required Actions variable: $Name"
    }
}

Require-Setting "GM_IGOR_EXE" $env:GM_IGOR_EXE
Require-Setting "GM_PROJECT" $env:GM_PROJECT
Require-Setting "GM_ANDROID_ARGS_JSON" $env:GM_ANDROID_ARGS_JSON

$igor = [System.IO.Path]::GetFullPath($env:GM_IGOR_EXE)
$project = Join-Path $env:GITHUB_WORKSPACE $env:GM_PROJECT
$project = [System.IO.Path]::GetFullPath($project)

if (-not (Test-Path -LiteralPath $igor -PathType Leaf)) {
    throw "Igor executable not found: $igor"
}
if (-not (Test-Path -LiteralPath $project -PathType Leaf) -or
    [System.IO.Path]::GetExtension($project) -ne ".yyp") {
    throw "GM_PROJECT must point to an existing GameMaker .yyp file: $project"
}

try {
    $igorArgs = ConvertFrom-Json -InputObject $env:GM_ANDROID_ARGS_JSON
} catch {
    throw "GM_ANDROID_ARGS_JSON must be a valid JSON array of Igor arguments. $($_.Exception.Message)"
}
if ($igorArgs -isnot [System.Array] -or $igorArgs.Count -eq 0) {
    throw "GM_ANDROID_ARGS_JSON must be a non-empty JSON array."
}

$outputDir = Join-Path $env:GITHUB_WORKSPACE "build/android"
New-Item -ItemType Directory -Force -Path $outputDir | Out-Null

Write-Host "GameMaker project: $project"
Write-Host "Igor executable: $igor"
Write-Host "Invoking the configured GameMaker Android export arguments."
& $igor @igorArgs
if ($LASTEXITCODE -ne 0) {
    throw "GameMaker Igor failed with exit code $LASTEXITCODE."
}

$apks = @(Get-ChildItem -Path $outputDir -Filter "*.apk" -File -Recurse -ErrorAction SilentlyContinue)
if ($apks.Count -eq 0) {
    throw "Igor returned success, but no APK was found under $outputDir. Check the configured Igor output arguments."
}
$apks | ForEach-Object { Write-Host "APK: $($_.FullName)" }
