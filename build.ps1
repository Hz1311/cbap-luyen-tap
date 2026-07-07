# build.ps1 - Embed CBAP_luyen_tap.md into the <script id="md"> block of index.html.
# Run this after editing CBAP_luyen_tap.md, then commit both files.
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $MyInvocation.MyCommand.Path
$mdPath   = Join-Path $root 'CBAP_luyen_tap.md'
$htmlPath = Join-Path $root 'index.html'

$md   = Get-Content -Raw -Encoding UTF8 $mdPath
$html = Get-Content -Raw -Encoding UTF8 $htmlPath

if ($md -match '</script>') { throw 'CBAP_luyen_tap.md contains a literal </script> - cannot embed safely.' }

$startTag = '<script type="text/markdown" id="md">'
$endTag   = '</script>'
$si = $html.IndexOf($startTag)
if ($si -lt 0) { throw 'Cannot find <script id="md"> in index.html.' }
$afterStart = $si + $startTag.Length
$ei = $html.IndexOf($endTag, $afterStart)
if ($ei -lt 0) { throw 'Cannot find closing </script> of the data block.' }

$new = $html.Substring(0, $afterStart) + $md + $html.Substring($ei)
$enc = New-Object System.Text.UTF8Encoding($false)
[System.IO.File]::WriteAllText($htmlPath, $new, $enc)

$q = ([regex]::Matches($md, '(?m)^\*\*[A-L]\d+\.\*\*\s')).Count
Write-Output ("OK - embedded {0} questions into index.html ({1} chars)." -f $q, $new.Length)