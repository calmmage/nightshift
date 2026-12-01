<#
.SYNOPSIS
  Read-only shift status for native Windows.
.DESCRIPTION
  -Json prints the report as one JSON object on one line; docs/commands.md lists every field.
#>
param(
    [string]$Project = [Environment]::CurrentDirectory,
    [string]$Run = '',
    [switch]$Json
)

Set-StrictMode -Version 2.0
$ErrorActionPreference = 'Stop'
$pluginRoot = Resolve-Path (Join-Path $PSScriptRoot '../..')
Import-Module (Join-Path $pluginRoot 'lib/Nightshift.psm1') -Force -DisableNameChecking
$workspace = Resolve-NSWorkspaceRoot $Project
exit (Write-NSStatusReport -Workspace $workspace -Run $Run -Json:$Json)
