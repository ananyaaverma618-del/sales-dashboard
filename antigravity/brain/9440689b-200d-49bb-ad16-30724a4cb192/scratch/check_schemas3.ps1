$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
}

$tbls = @("orders", "users")
foreach ($t in $tbls) {
    try {
        $r = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/$t?select=*&limit=1" -Headers $headers -Method Get
        Write-Host "Table $t exists! Count: $($r.Count)"
        Write-Host "Columns: $(($r[0].PSObject.Properties.Name) -join ', ')"
    } catch {
        Write-Host "Table $t error: $_"
    }
}
