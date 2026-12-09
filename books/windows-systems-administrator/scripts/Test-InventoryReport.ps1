#requires -Version 5.1
[CmdletBinding()]
param([Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]$RunDirectory)
$ErrorActionPreference = 'Stop'
$summary = Get-Content -LiteralPath (Join-Path $RunDirectory 'summary.json') -Raw |
    ConvertFrom-Json
$rows = @(Import-Csv -LiteralPath (Join-Path $RunDirectory 'inventory.csv'))
$ok = @($rows | Where-Object Status -eq 'OK').Count
$failed = @($rows | Where-Object Status -eq 'Failed').Count
$unique = @($rows.RequestedName | Select-Object -Unique).Count
if ($rows.Count -eq 0) { throw 'Inventory report has no target rows.' }
foreach ($row in $rows) {
    if ([string]::IsNullOrWhiteSpace($row.RequestedName) -or
        [string]::IsNullOrWhiteSpace($row.CheckedUtc)) {
        throw 'Inventory row lacks a requested name or check timestamp.'
    }
    if ($row.Status -eq 'OK' -and
        ([string]::IsNullOrWhiteSpace($row.ObservedName) -or
         [string]::IsNullOrWhiteSpace($row.OS) -or
         [string]::IsNullOrWhiteSpace($row.Build) -or
         [string]::IsNullOrWhiteSpace($row.MemoryGiB) -or
         [string]::IsNullOrWhiteSpace($row.LastBoot))) {
        throw 'Successful inventory row lacks required data.'
    }
    if ($row.Status -eq 'Failed' -and
        [string]::IsNullOrWhiteSpace($row.Error)) {
        throw 'Failed inventory row lacks an error description.'
    }
}
if ($rows.Count -ne $summary.Requested -or $unique -ne $rows.Count -or
    $ok -ne $summary.Succeeded -or $failed -ne $summary.Failed -or
    ($ok + $failed) -ne $rows.Count -or
    ($failed -eq 0 -and $summary.Status -ne 'Complete') -or
    ($failed -gt 0 -and $summary.Status -ne 'Partial')) {
    throw 'Inventory report and summary do not reconcile.'
}
$summary
