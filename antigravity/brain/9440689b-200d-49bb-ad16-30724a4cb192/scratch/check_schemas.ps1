$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
}

# Check if there are other tables in public schema
# We can try inserting a dummy record or checking options / errors
$tbls = @("products", "destinations", "wallet", "wallets", "transactions", "orders", "users")
foreach ($t in $tbls) {
    try {
        $r = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/$t?limit=1" -Headers $headers -Method Get
        Write-Output "Table $t exists, count: $($r.Count)"
        if ($r.Count -gt 0) {
            Write-Output "Columns for $t : $(($r[0].PSObject.Properties.Name) -join ', ')"
        }
    } catch {
        Write-Output "Table $t error: $_"
    }
}
