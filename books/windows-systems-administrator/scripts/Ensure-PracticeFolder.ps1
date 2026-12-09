#requires -Version 5.1
[CmdletBinding(SupportsShouldProcess)]
param([Parameter(Mandatory)][ValidateNotNullOrEmpty()][string]$Path)
$ErrorActionPreference = 'Stop'
if (-not [System.IO.Path]::IsPathRooted($Path) -or $Path.StartsWith('\\')) {
    throw 'Specify an approved absolute local practice folder path.'
}
$Path = [System.IO.Path]::GetFullPath($Path)
$parent = Split-Path -Parent $Path
if (-not $parent -or -not (Test-Path -LiteralPath $parent -PathType Container)) {
    throw 'The approved parent directory must already exist.'
}
if (Test-Path -LiteralPath $Path) {
    if (-not (Test-Path -LiteralPath $Path -PathType Container)) {
        throw 'A non-directory item already exists at that path.'
    }
    return
}
if ($PSCmdlet.ShouldProcess($Path, 'Create practice folder')) {
    New-Item -Path $Path -ItemType Directory -ErrorAction Stop | Out-Null
}
