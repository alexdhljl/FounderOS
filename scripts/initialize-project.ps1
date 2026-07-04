param(
  [Parameter(Mandatory = $true)]
  [string]$ProjectName,

  [Parameter(Mandatory = $true)]
  [ValidatePattern('^[a-z0-9-]+$')]
  [string]$ProjectSlug
)

$ErrorActionPreference = 'Stop'
$projectRoot = (Get-Location).Path
$founderRoot = Split-Path -Parent $PSScriptRoot

function Copy-IfMissing {
  param([string]$Source, [string]$Destination)
  if (-not (Test-Path -LiteralPath $Destination)) {
    Copy-Item -LiteralPath $Source -Destination $Destination
    Write-Output "Created $Destination"
  } else {
    Write-Output "Preserved existing $Destination"
  }
}

Copy-IfMissing (Join-Path $founderRoot 'templates\project-AGENTS.md') (Join-Path $projectRoot 'AGENTS.md')

$projectBrief = Join-Path $founderRoot "projects\$ProjectSlug.md"
if (-not (Test-Path -LiteralPath $projectBrief)) {
  Copy-Item -LiteralPath (Join-Path $founderRoot 'templates\project-brief.md') -Destination $projectBrief
  $content = Get-Content -Raw -LiteralPath $projectBrief
  $content = $content.Replace('[Project Name]', $ProjectName)
  Set-Content -LiteralPath $projectBrief -Value $content -Encoding utf8
  Write-Output "Created $projectBrief"
}

$decisionDirectory = Join-Path $projectRoot 'docs\decisions'
if (-not (Test-Path -LiteralPath $decisionDirectory)) {
  New-Item -ItemType Directory -Path $decisionDirectory | Out-Null
}

$version = (Get-Content -Raw -LiteralPath (Join-Path $founderRoot 'VERSION')).Trim()
$versionFile = Join-Path $projectRoot 'FOUNDEROS_VERSION'
if (-not (Test-Path -LiteralPath $versionFile)) {
  Set-Content -LiteralPath $versionFile -Value $version -Encoding utf8
  Write-Output "Pinned project metadata to FounderOS $version"
}

Write-Output "FounderOS initialization complete for $ProjectName."
