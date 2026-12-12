# Creates one GitHub issue per remaining launch-plan item and adds each to the Cannux roadmap project
# with its Phase set. Safe to run more than once: issues whose title already exists are not duplicated.
#
# Before running:
#   1. Install the GitHub CLI:   winget install GitHub.cli
#   2. Sign in with project access:   gh auth login   then   gh auth refresh -s project
#   3. Create the labels first:   .\create-labels.ps1
#
# Usage (from this folder):
#   .\create-roadmap-issues.ps1 -ProjectNumber 1 -DryRun     # show what would happen, change nothing
#   .\create-roadmap-issues.ps1 -ProjectNumber 1             # do it

param(
  [Parameter(Mandatory = $true)][int]$ProjectNumber,
  [string]$Owner = "cannux",
  [switch]$DryRun
)

$ErrorActionPreference = "Stop"
$utf8 = New-Object System.Text.UTF8Encoding $false
$items = Get-Content -Raw -Encoding UTF8 "$PSScriptRoot\roadmap-issues.json" | ConvertFrom-Json

# --- Project and Phase field ---------------------------------------------------------------
$project = gh project view $ProjectNumber --owner $Owner --format json | ConvertFrom-Json
Write-Host "Project: $($project.title)"

function Get-PhaseField {
  $fields = (gh project field-list $ProjectNumber --owner $Owner --format json | ConvertFrom-Json).fields
  return $fields | Where-Object { $_.name -eq "Phase" }
}

$phase = Get-PhaseField
if (-not $phase) {
  $opts = (0..9 | ForEach-Object { "Phase $_" }) -join ","
  if ($DryRun) { Write-Host "[dry run] Would create single-select field 'Phase' ($opts)" }
  else {
    Write-Host "Creating field 'Phase'..."
    gh project field-create $ProjectNumber --owner $Owner --name "Phase" --data-type SINGLE_SELECT --single-select-options $opts | Out-Null
    $phase = Get-PhaseField
  }
}

# --- Existing issue titles, per repo (to avoid duplicates) ----------------------------------
$existing = @{}
foreach ($repo in ($items.repo | Sort-Object -Unique)) {
  $titles = gh issue list --repo "$Owner/$repo" --state all --limit 1000 --json title | ConvertFrom-Json
  $existing[$repo] = @($titles | ForEach-Object { $_.title })
}

# --- Create issues and add them to the project ---------------------------------------------
$created = 0; $skipped = 0
foreach ($i in $items) {
  if ($existing[$i.repo] -contains $i.title) {
    Write-Host "skip   $($i.repo): $($i.title) (already exists)"
    $skipped++; continue
  }
  if ($DryRun) {
    Write-Host "[dry run] $($i.phase) | $($i.repo): $($i.title)  [$($i.labels -join ', ')]"
    continue
  }

  $bodyFile = [System.IO.Path]::GetTempFileName()
  $body = $i.body + "`n`n---`n_From the Cannux launch plan, $($i.phase)._"
  [System.IO.File]::WriteAllText($bodyFile, $body, $utf8)

  $url = gh issue create --repo "$Owner/$($i.repo)" --title $i.title --body-file $bodyFile --label ($i.labels -join ",")
  Remove-Item $bodyFile
  $url = ($url | Select-Object -Last 1).Trim()

  $item = gh project item-add $ProjectNumber --owner $Owner --url $url --format json | ConvertFrom-Json
  $option = $phase.options | Where-Object { $_.name -eq $i.phase }
  if ($option) {
    gh project item-edit --id $item.id --project-id $project.id --field-id $phase.id --single-select-option-id $option.id | Out-Null
  } else {
    Write-Warning "No '$($i.phase)' option in the Phase field; set it by hand for $url"
  }

  Write-Host "added  $($i.phase) | $url"
  $created++
}

Write-Host ""
Write-Host "Done. Created: $created  Skipped: $skipped  Total in plan: $($items.Count)"
