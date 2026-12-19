param(
  [Parameter(Mandatory=$true)][string]$Token
)

$ErrorActionPreference = 'Stop'
$owner = 'djgamer0945-crypto'
$repo  = 'Finding-Child-learn'
$base  = 'main'
$branch = 'add-observation-form-record-view-simulated-data'
$headers = @{
  Authorization = "Bearer $Token"
  Accept        = 'application/vnd.github+json'
  'X-GitHub-Api-Version' = '2022-11-28'
  'User-Agent'  = 'opencode-helper'
}

function Api($method, $uri, $body=$null) {
  $params = @{ Method=$method; Uri=$uri; Headers=$headers }
  if ($null -ne $body) { $params.Body = ($body | ConvertTo-Json -Depth 10); $params.ContentType = 'application/json' }
  return Invoke-RestMethod @params
}

# 1) Get base branch SHA
$ref = Api GET "https://api.github.com/repos/$owner/$repo/git/ref/heads/$base"
$sha = $ref.object.sha
Write-Host "Base $base SHA: $sha"

# 2) Create branch (or reuse if exists)
try {
  Api POST "https://api.github.com/repos/$owner/$repo/git/refs" @{ ref = "refs/heads/$branch"; sha = $sha } | Out-Null
  Write-Host "Created branch $branch"
} catch {
  Write-Host "Branch may already exist, continuing: $($_.Exception.Message)"
}

# 3) Upload/update files via Contents API
$files = @(
  @{ local = Join-Path $PSScriptRoot 'atria_structured_educator_observations.html'; remote = 'atria_structured_educator_observations.html' },
  @{ local = Join-Path $PSScriptRoot 'simulated_observation_data.csv'; remote = 'simulated_observation_data.csv' },
  @{ local = Join-Path $PSScriptRoot 'README_Atria_Educator_Observations.txt'; remote = 'README_Atria_Educator_Observations.txt' }
)

foreach ($f in $files) {
  $bytes = [System.IO.File]::ReadAllBytes($f.local)
  $b64 = [Convert]::ToBase64String($bytes)
  $uri = "https://api.github.com/repos/$owner/$repo/contents/$($f.remote)"
  $remoteSha = $null
  try {
    $existing = Api GET "$uri`?ref=$branch"
    $remoteSha = $existing.sha
  } catch { }
  $body = @{ message = "Add observation form, record view, and simulated observation data"; content = $b64; branch = $branch }
  if ($remoteSha) { $body.sha = $remoteSha }
  Api PUT $uri $body | Out-Null
  Write-Host "Uploaded $($f.remote)"
}

# 4) Create PR
$prBody = @'
## Summary
- Adds/updates the standalone observation form (`atria_structured_educator_observations.html`) with a working form entry flow.
- Includes a record view with search, category filter, date sorting, delete, and CSV export.
- Adds simulated observation data (preloaded on first run) and an explicit `simulated_observation_data.csv` (fictional/sample students only).

## Notes
- Standalone prototype (no server / no real Atria SIP Portal connection). Uses browser-local storage.
- No real child personal information included.
'@
try {
  $pr = Api POST "https://api.github.com/repos/$owner/$repo/pulls" @{ title = 'Add observation form, record view, and simulated observation data'; head = $branch; base = $base; body = $prBody }
  Write-Host "PR created: $($pr.html_url)"
} catch {
  # PR may already exist
  $prs = Api GET "https://api.github.com/repos/$owner/$repo/pulls?head=$owner`:$branch&state=open"
  if ($prs.Count -gt 0) { Write-Host "PR already exists: $($prs[0].html_url)" } else { throw }
}
