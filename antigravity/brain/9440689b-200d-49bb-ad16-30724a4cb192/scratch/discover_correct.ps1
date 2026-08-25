$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
}

$tbls = @(
  "orders", "users", "products", "destinations", "countries", "sales", "wallet", 
  "wallets", "transactions", "wallet_transactions", "daily_summary", "monthly_summary",
  "sales_reps", "targets", "plans", "packages", "items", "categories"
)

foreach ($t in $tbls) {
    try {
        $url = "$supabaseUrl/rest/v1/${t}?select=*&limit=1"
        $r = Invoke-RestMethod -Uri $url -Headers $headers -Method Get
        Write-Output "FOUND: ${t} -> count: $($r.Count)"
        if ($r.Count -gt 0) {
            Write-Output "  Fields: $(($r[0].PSObject.Properties.Name) -join ', ')"
        }
    } catch {
        # not found
    }
}
