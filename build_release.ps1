# Build de l'APK release avec Flutter 3.35.7 (Dart 3.9) — la version utilisée par le projet.
# Le journal complet est écrit dans build_release.log (racine du projet).
$ErrorActionPreference = 'Continue'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $root
$flutter = 'C:\Users\LNV\Desktop\flutter_windows_3.35.7-stable\flutter\bin\flutter.bat'
$log = Join-Path $root 'build_release.log'

"=== $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss') ===" | Out-File $log -Encoding utf8
function Run($label, $cmdArgs) {
  "`n>>> flutter $label" | Out-File $log -Append -Encoding utf8
  & $flutter @cmdArgs 2>&1 | ForEach-Object { $l = "$_"; Write-Host $l; Add-Content -Path $log -Value $l -Encoding UTF8 }
  "<<< flutter $label : code $LASTEXITCODE" | Out-File $log -Append -Encoding utf8
  return $LASTEXITCODE
}

Run 'version' @('--version') | Out-Null
Run 'clean' @('clean') | Out-Null
$pub = Run 'pub get' @('pub', 'get')
if ($pub -ne 0) { "BUILD_RESULT=PUB_GET_FAILED" | Out-File $log -Append -Encoding utf8; exit 1 }
$code = Run 'build apk --release' @('build', 'apk', '--release')
if ($code -eq 0) { "BUILD_RESULT=OK" } else { "BUILD_RESULT=FAILED" } | Out-File $log -Append -Encoding utf8
