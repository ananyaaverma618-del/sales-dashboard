$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
}

# Let's test standard words
$words = @(
    "users", "user", "profiles", "profile", "auth", "accounts", "account",
    "products", "product", "items", "item", "destinations", "destination", "countries", "country", "packages", "package", "plans", "plan",
    "sales", "sales_rep", "sales_reps", "salesreps", "salesrep", "reps", "rep", "employees", "employee", "staff", "agents", "agent",
    "wallet", "wallets", "wallet_summary", "wallet_transactions", "transactions", "transaction", "balance",
    "targets", "target", "goals", "goal",
    "orders", "order_items", "order_details", "order_history",
    "customers", "customer", "leads", "lead", "clients", "client",
    "sims", "sim", "esims", "esim", "bundles", "bundle", "regions", "region",
    "tbl_users", "tbl_orders", "tbl_products", "tbl_sales", "tbl_wallet",
    "voyx_users", "voyx_orders", "voyx_products", "voyx_sales", "voyx_wallet",
    "app_users", "app_orders", "app_products", "app_wallet",
    "dim_users", "dim_products", "dim_reps", "dim_sales_rep", "fact_orders",
    "user_details", "product_details", "sales_agent", "sales_agents"
)

$found = @()

foreach ($w in $words) {
    try {
        $res = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/$w?select=*&limit=1" -Headers $headers -Method Get
        Write-Output ">>> FOUND: $w"
        $found += $w
        if ($res.Count -gt 0) {
            Write-Output "  Fields: $(($res[0].PSObject.Properties.Name) -join ', ')"
            $res[0] | ConvertTo-Json -Depth 2
        } else {
            Write-Output "  (Empty table)"
        }
    } catch {
        # continue
    }
}

Write-Output "`nTotal found tables: $($found.Count)"
