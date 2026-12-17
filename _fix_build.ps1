$ErrorActionPreference = 'Continue'
Set-Location "x:\Documents\The Standard Software Company\Tolino\Launcher"

New-Item -ItemType Directory -Force -Path "_res_v2_backup" | Out-Null

# Move every resource dir that requires API >= 20 out of the build tree.
Get-ChildItem "tolino_src\res" -Directory | Where-Object { $_.Name -match '-v2\d' -or $_.Name -match 'watch' } | ForEach-Object {
    Move-Item $_.FullName (Join-Path "_res_v2_backup" $_.Name) -Force -ErrorAction SilentlyContinue
}

$java = ".\tools\jdk17\jdk-17.0.21.1+2\bin\java.exe"

for ($i = 0; $i -lt 6; $i++) {
    if (Test-Path "tolino_src\build") { Remove-Item -Recurse -Force "tolino_src\build" }
    & $java -jar ".\tools\apktool.jar" b tolino_src -o TolinoLaunchpad_unsigned.apk *> build_err.txt
    $code = $LASTEXITCODE
    if ($code -eq 0) { "BUILD_OK iter=$i"; break }

    $hits = Select-String -Path build_err.txt -Pattern 'public\.xml:(\d+): error: no definition for declared symbol'
    if (-not $hits) {
        "NO_PUBLIC_ERRORS iter=$i code=$code"
        Select-String -Path build_err.txt -Pattern 'error:' | Select-Object -First 15 | ForEach-Object { $_.Line.Trim() }
        break
    }
    $nums = $hits | ForEach-Object { [int]$_.Matches[0].Groups[1].Value } | Sort-Object -Unique
    $lines = [System.IO.File]::ReadAllLines("tolino_src\res\values\public.xml")
    $keep = New-Object System.Collections.Generic.List[string]
    for ($n = 0; $n -lt $lines.Count; $n++) {
        if ($nums -notcontains ($n + 1)) { $keep.Add($lines[$n]) }
    }
    [System.IO.File]::WriteAllLines("tolino_src\res\values\public.xml", $keep, (New-Object System.Text.UTF8Encoding($false)))
    "REMOVED $($nums.Count) public.xml lines iter=$i code=$code"
}
