$ErrorActionPreference = 'Continue'
Set-Location "x:\Documents\The Standard Software Company\Tolino\Launcher"

$bt = ".\tools\build-tools\android-14"

Write-Host "=== ZIPALIGN ==="
& "$bt\zipalign.exe" -f 4 TolinoLaunchpad_unsigned.apk TolinoLaunchpad_aligned.apk
Write-Host "zipalign exit: $LASTEXITCODE"

Write-Host "=== SIGN ==="
& "$bt\apksigner.bat" sign --ks tolino_custom.jks --ks-pass pass:tolino1234 --ks-key-alias tolino --min-sdk-version 19 TolinoLaunchpad_aligned.apk
Write-Host "sign exit: $LASTEXITCODE"

Write-Host "=== VERIFY ==="
& "$bt\apksigner.bat" verify --min-sdk-version 19 TolinoLaunchpad_aligned.apk
Write-Host "verify exit: $LASTEXITCODE"

Get-ChildItem TolinoLaunchpad_aligned.apk | Select-Object LastWriteTime, Length
