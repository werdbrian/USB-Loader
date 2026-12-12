@echo off
setlocal
powershell.exe -NoProfile -Command ^
  "$ErrorActionPreference = 'Stop';" ^
  "try {" ^
  "  $drive = [IO.DriveInfo]::new('D:\');" ^
  "  if (!$drive.IsReady) { throw 'D: is not ready. Connect your USB drive and try again.' }" ^
  "  if ($drive.DriveType -ne 'Removable') { throw 'D: is not a removable drive.' }" ^
  "  $files = @(Get-ChildItem -LiteralPath 'D:\' -File | Where-Object { $_.Name -match '^Loader *\((\d+)\)\.exe$' } | Sort-Object { [long]($_.BaseName -replace '\D','') } -Descending);" ^
  "  if (!$files.Count) { throw 'No numbered Loader executable found on D:.' }" ^
  "  $source = $files[0];" ^
  "  $shell = New-Object -ComObject Shell.Application;" ^
  "  $usb = $shell.Namespace(17).ParseName('D:');" ^
  "  if (!$usb) { throw 'Cannot locate D: in Explorer.' }" ^
  "  $folder = Join-Path $env:LOCALAPPDATA 'USB Loader';" ^
  "  New-Item -ItemType Directory -Path $folder -Force | Out-Null;" ^
  "  $local = Join-Path $folder $source.Name;" ^
  "  Copy-Item -LiteralPath $source.FullName -Destination $local -Force;" ^
  "  Write-Host ('Launching ' + $local);" ^
  "  Start-Process -FilePath $local -WorkingDirectory $folder;" ^
  "  $usb.InvokeVerb('Eject');" ^
  "  for ($i=0; $i -lt 40; $i++) {" ^
  "    Start-Sleep -Milliseconds 250;" ^
  "    if (!$drive.IsReady) { Write-Host 'D: is offline.'; exit 0 }" ^
  "  }" ^
  "  throw 'Loader launched, but ejection is unconfirmed. Check Windows before unplugging.'" ^
  "} catch { Write-Host $_.Exception.Message -ForegroundColor Red; exit 1 }"
if errorlevel 1 (
  pause
  exit /b 1
)
