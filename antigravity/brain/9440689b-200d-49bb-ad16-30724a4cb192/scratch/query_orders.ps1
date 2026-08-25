$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
}

Write-Output "--- Testing 'orders' table ---"
try {
    $res = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/orders?select=*" -Headers $headers -Method Get
    Write-Output "orders count: $($res.Count)"
    if ($res.Count -gt 0) {
        $res | Select-Object -First 3 | ConvertTo-Json -Depth 5
    }
} catch {
    $resp = $_.Exception.Response
    if ($resp) {
        $stream = $resp.GetResponseStream()
        $reader = New-Object System.IO.StreamReader($stream)
        Write-Output "orders error: $($reader.ReadToEnd())"
    }
}

# Let's test non-existing tables with different prefixes to get schema cache hints
$letters = [char[]]([char]'a'..[char]'z')
$discoveredHints = @{}

foreach ($char in $letters) {
    try {
        $dummy = "tbl_$char"
        $req = [System.Net.WebRequest]::Create("$supabaseUrl/rest/v1/$dummy")
        $req.Headers.Add("apikey", $apiKey)
        $req.Headers.Add("Authorization", "Bearer $apiKey")
        $resp = $req.GetResponse()
    } catch [System.Net.WebException] {
        $resp = $_.Exception.Response
        if ($resp) {
            $stream = $resp.GetResponseStream()
            $reader = New-Object System.IO.StreamReader($stream)
            $err = $reader.ReadToEnd()
            if ($err -match 'Perhaps you meant the (table|view) ''public\.([^'']+)''') {
                $found = $Matches[2]
                $discoveredHints[$found] = $true
            }
        }
    }
}

Write-Output "`nDiscovered tables from hints:"
$discoveredHints.Keys | ForEach-Object { Write-Output "  - $_" }
