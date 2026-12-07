# Builds TrafficLab and its runtime together, then exercises the loopback-only self-test.
[CmdletBinding()]
param()
$ErrorActionPreference = 'Stop'
$repo = (Resolve-Path -LiteralPath (Join-Path $PSScriptRoot '..')).ProviderPath
$run = Join-Path $repo ('build/self-test-' + [guid]::NewGuid().ToString('N'))
$package = Join-Path $run 'app'
$report = Join-Path $run 'self-test.txt'
& (Join-Path $repo 'tool/build-trafficlab.ps1') -OutputDirectory $package | Out-Host
$launch = @{
    FilePath = (Join-Path $package 'TrafficLab.exe')
    WorkingDirectory = $package
    ArgumentList = @('--self-test', ('"' + $report + '"'))
    PassThru = $true
    WindowStyle = 'Hidden'
}
$process = Start-Process @launch
try {
    if (!$process.WaitForExit(120000)) {
        $process.Kill($true)
        throw 'TrafficLab self-test timed out after 120 seconds.'
    }
    if (Test-Path -LiteralPath $report -PathType Leaf) { Get-Content -LiteralPath $report }
    if ($process.ExitCode -ne 0 -or !(Test-Path -LiteralPath $report -PathType Leaf)) {
        throw "TrafficLab self-test failed: $($process.ExitCode). Results: $run"
    }
}
finally { $process.Dispose() }