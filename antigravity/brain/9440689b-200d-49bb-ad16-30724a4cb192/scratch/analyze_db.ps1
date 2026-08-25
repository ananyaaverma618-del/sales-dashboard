$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
}

Write-Output "--- 1. Querying orders count & range ---"
$orders = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/orders?select=*&limit=10" -Headers $headers -Method Get
Write-Output "Orders sample (10 rows):"
$orders | Format-Table -AutoSize

Write-Output "`n--- 2. Checking distinct created_by, product_id, user_id in orders ---"
$allOrders = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/orders?select=created_by,product_id,user_id,amount,discount_amount,order_date_time&limit=1000" -Headers $headers -Method Get
$createdBys = $allOrders | Select-Object -ExpandProperty created_by -Unique
$productIds = $allOrders | Select-Object -ExpandProperty product_id -Unique
$dates = $allOrders | Select-Object -ExpandProperty order_date_time -Unique | Sort-Object

Write-Output "Distinct created_by (Sales Rep IDs): $($createdBys -join ', ')"
Write-Output "Distinct product_id (Destination/Product IDs): $($productIds -join ', ')"
Write-Output "Date range: $($dates[0]) to $($dates[-1]) (Total distinct dates: $($dates.Count))"
Write-Output "Total orders fetched: $($allOrders.Count)"

Write-Output "`n--- 3. Testing tables for Users/SalesReps/Products ---"
$testTables = @(
    "users", "user", "profiles", "profile", "employees", "employee", "sales_reps", "sales_rep", "salesreps", "salesrep", 
    "reps", "rep", "agents", "agent", "products", "product", "destinations", "destination", "countries", "country", 
    "packages", "package", "plans", "plan", "wallets", "wallet", "wallet_summary", "transactions", "transaction", 
    "targets", "target", "sales", "daily_summary", "monthly_summary", "customers", "customer"
)

foreach ($tbl in $testTables) {
    try {
        $res = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/$tbl?limit=5" -Headers $headers -Method Get
        Write-Output "FOUND TABLE: $tbl ($($res.Count) rows)"
        $res | Format-Table -AutoSize
    } catch {
        # check error message
        $msg = $_.ErrorDetails.Message
        if (-not $msg) { $msg = $_.Exception.Message }
        # Write-Output "Not found: $tbl -> $msg"
    }
}
