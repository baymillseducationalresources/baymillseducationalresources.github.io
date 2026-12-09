#requires -Version 5.1
# Adjust these approved targets and folder before scheduling.
$ErrorActionPreference = 'Stop'
$targets = @('FILE01','APP01')
& "$PSScriptRoot\Get-NorthlineInventory.ps1" -ComputerName $targets -OutputDirectory 'C:\NorthlineReports'
exit $LASTEXITCODE
