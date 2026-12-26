[CmdletBinding()]
param(
    [switch]$KeepWebView2 = $true,
    [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$EdgeAppRoot = Join-Path ${env:ProgramFiles(x86)} "Microsoft\Edge\Application"
$WebViewRoot = Join-Path ${env:ProgramFiles(x86)} "Microsoft\EdgeWebView\Application"

$Report = [PSCustomObject]@{
    ToolVersion     = "2.3"
    EdgeInstalled   = (Test-Path -LiteralPath $EdgeAppRoot)
    WebView2Present = (Test-Path -LiteralPath $WebViewRoot)
    KeepWebView2    = [bool]$KeepWebView2
    DryRun          = [bool]$DryRun
}
$Report | ConvertTo-Json -Depth 3
