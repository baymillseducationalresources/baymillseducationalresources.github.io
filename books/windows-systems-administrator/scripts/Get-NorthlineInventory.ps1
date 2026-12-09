#requires -Version 5.1
[CmdletBinding()]
param(
    [Parameter(Mandatory)]
    [ValidateNotNullOrEmpty()]
    [string[]]$ComputerName,

    [Parameter(Mandatory)]
    [ValidateNotNullOrEmpty()]
    [string]$OutputDirectory
)

# Validate all targets before contacting any server.
$targets = @(
    foreach ($name in $ComputerName) {
        if ([string]::IsNullOrWhiteSpace($name) -or $name -notmatch '^(?i:[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?)(?:\.[a-z0-9](?:[a-z0-9-]{0,61}[a-z0-9])?)*$' -or
            $name.Length -gt 253) {
            throw "Invalid computer name: $name"
        }
        $name.ToLowerInvariant()
    }
)
# Remove repeated names without changing the first occurrence order.
$targets = @($targets | Select-Object -Unique)
if ($targets.Count -eq 0) { throw 'At least one approved target is required.' }
if (-not (Test-Path -LiteralPath $OutputDirectory -PathType Container)) {
    throw 'OutputDirectory must be an existing approved report folder.'
}
$folder = Get-Item -LiteralPath $OutputDirectory -ErrorAction Stop
if ($folder.PSProvider.Name -ne 'FileSystem') {
    throw 'OutputDirectory must be a file-system directory.'
}

# A new directory for every run prevents replacement of earlier evidence.
$runId = [guid]::NewGuid().ToString('N')
$run = Join-Path $folder.FullName $runId
New-Item -Path $run -ItemType Directory -ErrorAction Stop | Out-Null
$report = Join-Path $run 'inventory.csv'
$summary = Join-Path $run 'summary.json'
$rows = @(
    foreach ($name in $targets) {
        $session = $null
        $stage = 'Connect'
        try {
            $session = New-CimSession -ComputerName $name -ErrorAction Stop
            $stage = 'Read operating system'
            $os = Get-CimInstance -CimSession $session -ClassName Win32_OperatingSystem -ErrorAction Stop
            if ($null -eq $os) { throw 'No operating-system object returned.' }
            $stage = 'Read computer system'
            $cs = Get-CimInstance -CimSession $session -ClassName Win32_ComputerSystem -ErrorAction Stop
            if ($null -eq $cs) { throw 'No computer-system object returned.' }
            $stage = 'Validate returned fields'
            if ([string]::IsNullOrWhiteSpace($cs.Name) -or
                [string]::IsNullOrWhiteSpace($os.Caption) -or
                [string]::IsNullOrWhiteSpace([string]$os.BuildNumber) -or
                $null -eq $os.LastBootUpTime -or
                $null -eq $cs.TotalPhysicalMemory -or
                $cs.TotalPhysicalMemory -le 0) {
                throw 'One or more required inventory fields are missing.'
            }
            [pscustomobject]@{
                RequestedName = $name
                ObservedName = $cs.Name
                Status = 'OK'
                Stage = 'Complete'
                OS = $os.Caption
                Build = $os.BuildNumber
                MemoryGiB = [math]::Round($cs.TotalPhysicalMemory / 1GB, 2)
                LastBoot = $os.LastBootUpTime.ToString('o')
                CheckedUtc = [datetime]::UtcNow.ToString('o')
                Error = ''
            }
        }
        catch {
            [pscustomobject]@{
                RequestedName = $name
                ObservedName = ''
                Status = 'Failed'
                Stage = $stage
                OS = ''
                Build = ''
                MemoryGiB = ''
                LastBoot = ''
                CheckedUtc = [datetime]::UtcNow.ToString('o')
                Error = $_.Exception.Message
            }
        }
        finally {
            if ($null -ne $session) {
                try { Remove-CimSession -CimSession $session -ErrorAction Stop }
                catch { Write-Warning "CIM session cleanup failed for ${name}: $($_.Exception.Message)" }
            }
        }
    }
)
$rows | Export-Csv -LiteralPath $report -NoTypeInformation -Encoding UTF8 -NoClobber -ErrorAction Stop
$ok = @($rows | Where-Object Status -eq 'OK').Count
$failed = @($rows | Where-Object Status -eq 'Failed').Count
if ($rows.Count -ne $targets.Count -or ($ok + $failed) -ne $targets.Count) {
    throw 'Report row count does not match the target list.'
}
$state = if ($failed -eq 0) { 'Complete' } else { 'Partial' }
[pscustomobject]@{
    RunId = $runId
    FinishedUtc = [datetime]::UtcNow.ToString('o')
    Status = $state
    Requested = $targets.Count
    Succeeded = $ok
    Failed = $failed
    Csv = 'inventory.csv'
} | ConvertTo-Json | Set-Content -LiteralPath $summary -Encoding UTF8 -ErrorAction Stop
Write-Output $run
# Exit 0 for complete; nonzero for a partial inventory. A terminating
# failure before writing a summary leaves the run unverified.
if ($failed -gt 0) { exit 2 }
exit 0
