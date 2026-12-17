$ErrorActionPreference = 'Continue'
Set-Location "x:\Documents\The Standard Software Company\Tolino\Launcher"

$mf = "tolino_src\AndroidManifest.xml"
Copy-Item $mf "_res_v2_backup\AndroidManifest.full.bak" -Force

$t = [System.IO.File]::ReadAllText($mf)
foreach ($a in @('compileSdkVersion','compileSdkVersionCodename','appComponentFactory','networkSecurityConfig','directBootAware')) {
    $t = [regex]::Replace($t, '\s+android:' + $a + '="[^"]*"', '')
}
[System.IO.File]::WriteAllText($mf, $t, (New-Object System.Text.UTF8Encoding($false)))
"manifest stripped; remaining-newer-attrs=" + ([regex]::Matches($t, 'android:(compileSdkVersion|appComponentFactory|networkSecurityConfig|directBootAware)')).Count

$java = ".\tools\jdk17\jdk-17.0.21.1+2\bin\java.exe"
if (Test-Path "tolino_src\build") { Remove-Item -Recurse -Force "tolino_src\build" }
& $java -jar ".\tools\apktool.jar" b tolino_src -o TolinoLaunchpad_unsigned.apk *> build_err.txt
"EXIT=$LASTEXITCODE"
Select-String -Path build_err.txt -Pattern 'error:' | Select-Object -First 20 | ForEach-Object { $_.Line.Trim() }
