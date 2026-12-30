[CmdletBinding()]
param(
    [ValidateSet("VODKA-0.9.2", "vodka-continued-1.1.3", "Tequila-0.8.2", "larp-more-better-0.9.1")]
    [string]$TargetBuild = "VODKA-0.9.2",

    [ValidateRange(2, 8)]
    [int]$Bounces = 4,

    [ValidateRange(6, 32)]
    [int]$VramGb = 12,

    [ValidateSet("Performance", "Balanced", "Quality", "DLAA")]
    [string]$DlssMode = "Quality"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

$meetsVram = $VramGb -ge 8
$recommendedBounces = if ($VramGb -ge 16) { [Math]::Min(8, $Bounces) } elseif ($VramGb -ge 12) { [Math]::Min(4, $Bounces) } else { 2 }

$summary = [ordered]@{
    Mod                     = "VIPT-GTA6"
    Version                 = "v0.4.0"
    TargetBuild             = $TargetBuild
    NvidiaRtxRequired       = $true
    VramGb                  = $VramGb
    MeetsMinimumVram        = $meetsVram
    RequestedBounces        = $Bounces
    RecommendedBounces      = $recommendedBounces
    PathTracedShadows       = $true
    RestirPathGuiding       = $true
    DlssPreset              = $DlssMode
    RayReconstructionActive = $true
    InGameHotkey            = "F10"
}

$summary | ConvertTo-Json -Depth 3
