$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
}

$wordlist = @(
    "orders", "order", "users", "user", "profiles", "profile", "employees", "employee", "sales_reps", "sales_rep", "salesreps", "salesrep",
    "reps", "rep", "agents", "agent", "staff", "staffs", "accounts", "account", "customers", "customer", "products", "product", "destinations",
    "destination", "countries", "country", "packages", "package", "plans", "plan", "regions", "region", "wallets", "wallet", "wallet_transactions",
    "wallet_summary", "transactions", "transaction", "targets", "target", "sales", "sales_data", "sales_performance", "daily_summary", "monthly_summary",
    "categories", "category", "items", "item", "leads", "lead", "esims", "esim", "sims", "sim", "vendors", "vendor", "partners", "partner"
)

$found = @{}

foreach ($w in $wordlist) {
    try {
        $res = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/$w?limit=3" -Headers $headers -Method Get
        Write-Output ">>> FOUND TABLE: $w (rows returned: $($res.Count))"
        if ($res.Count -gt 0) {
            $found[$w] = $res
            Write-Output "Columns: $(($res[0].PSObject.Properties.Name) -join ', ')"
            Write-Output "Sample:"
            $res | Select-Object -First 2 | ConvertTo-Json -Depth 3
            Write-Output "----------------------------------------"
        }
    } catch {
        # ignore 404
    }
}
