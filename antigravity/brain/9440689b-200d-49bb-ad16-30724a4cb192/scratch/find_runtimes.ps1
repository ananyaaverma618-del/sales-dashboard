Write-Output "--- Checking PATH and executables ---"
$cmdList = @("node.exe", "npm.cmd", "npx.cmd", "python.exe", "py.exe", "code.cmd", "git.exe", "vite.cmd")

foreach ($c in $cmdList) {
    $loc = Get-Command $c -ErrorAction SilentlyContinue
    if ($loc) {
        Write-Output "$c found at: $($loc.Source)"
    } else {
        Write-Output "$c not in PATH"
    }
}

Write-Output "`n--- Checking AppData & Program Files for Node/Python ---"
$searchDirs = @(
    "$env:LOCALAPPDATA\Programs",
    "$env:APPDATA\npm",
    "C:\Program Files\nodejs",
    "C:\Program Files (x86)\nodejs",
    "$env:LOCALAPPDATA\Programs\Python",
    "C:\Python312", "C:\Python311", "C:\Python310"
)

foreach ($d in $searchDirs) {
    if (Test-Path $d) {
        Write-Output "Directory exists: $d"
        Get-ChildItem -Path $d -Recurse -Depth 2 -Filter *.exe -ErrorAction SilentlyContinue | Select-Object -ExpandProperty FullName
    }
}
