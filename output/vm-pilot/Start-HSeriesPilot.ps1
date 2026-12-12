$ErrorActionPreference = 'Stop'

# Run in Windows PowerShell from the Mac folder shared with the VM.
$run = Join-Path ([Environment]::GetFolderPath('MyDocuments')) ('H-Series-pilot-' + [DateTime]::Now.ToString('yyyyMMdd-HHmmss'))
New-Item -ItemType Directory -Path $run | Out-Null
Start-Transcript -Path (Join-Path $run 'pilot.log') | Out-Null
try {
    $wallpaper = Join-Path $run 'hyperbloom.png'
    Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'hyperbloom.png') -Destination $wallpaper
    Add-Type -TypeDefinition @'
using System.Runtime.InteropServices;
public static class HSeriesDesktop {
    [DllImport("user32.dll", CharSet = CharSet.Unicode, SetLastError = true)]
    public static extern bool SystemParametersInfo(uint action, uint parameter, string file, uint flags);
}
'@
    if (-not [HSeriesDesktop]::SystemParametersInfo(20, 0, $wallpaper, 3)) {
        throw 'Windows rejected the wallpaper change.'
    }
    Write-Host "Applied wallpaper: $wallpaper"

    try {
        $app = [Runtime.InteropServices.Marshal]::GetActiveObject('SolidEdge.Application')
    } catch {
        $app = New-Object -ComObject 'SolidEdge.Application'
    }
    $app.Visible = $true
    $members = @(
        @{ Name = 'medium-outdoor-standard'; Envelope = @(1320.8, 889, 1066.8); Mount = '45.8 x 28.2 in, 4 x diameter 0.500 in' }
        @{ Name = 'medium-outdoor-heavy_duty'; Envelope = @(1272.54, 889, 1262.38); Mount = '40.9 x 31.5 in, 4 x diameter 0.562 in' }
    )
    foreach ($member in $members) {
        try {
            $name = $member.Name
            $step = Join-Path $run "$name.step"
            Copy-Item -LiteralPath (Join-Path $PSScriptRoot "solid-edge-inputs\$name.step") -Destination $step
            $document = $app.Documents.Open($step)
            Write-Host "Opened $name in Solid Edge. Document type: $($document.Type)"
            Write-Host ("Expected envelope (mm): " + ($member.Envelope -join ' x '))
            Write-Host ("Expected mounting: " + $member.Mount)
            Write-Host 'Geometry result: UNKNOWN pending Solid Edge measurement.'
        } catch {
            Write-Warning ("{0}: {1}" -f $member.Name, $_.Exception.Message)
        }
    }
} finally {
    Stop-Transcript | Out-Null
    Write-Host "Pilot folder: $run"
}
