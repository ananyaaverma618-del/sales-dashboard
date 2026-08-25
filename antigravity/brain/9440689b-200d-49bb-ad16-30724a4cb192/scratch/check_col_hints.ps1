$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
}

# Let's test what happens when we try to select non-existent column to see column error hints
foreach ($tbl in @("products", "destinations")) {
    try {
        $url = "$supabaseUrl/rest/v1/${tbl}?select=dummy_column"
        $r = Invoke-RestMethod -Uri $url -Headers $headers -Method Get
    } catch {
        $resp = $_.Exception.Response
        if ($resp) {
            $reader = New-Object System.IO.StreamReader($resp.GetResponseStream())
            Write-Output "Table ${tbl} column hint: $($reader.ReadToEnd())"
        }
    }
}
