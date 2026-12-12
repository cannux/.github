# Creates or updates the standard Cannux labels in every repository.
# Needs the GitHub CLI (https://cli.github.com), signed in with: gh auth login
# Run from the folder that contains labels.json:  .\create-labels.ps1

$repos = ".github","cannux","cannux-archive-keyring","cannux-base-files","cannux-artwork",
         "cannux-defaults","cannux-live","cannux-audit","cannux-ledger","cannux-infra"

$labels = Get-Content -Raw -Encoding UTF8 "$PSScriptRoot\labels.json" | ConvertFrom-Json

foreach ($r in $repos) {
  Write-Host "=== cannux/$r ==="
  foreach ($l in $labels) {
    gh label create $l.name --repo "cannux/$r" --color $l.color --description $l.description --force
  }
}
