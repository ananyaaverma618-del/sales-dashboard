$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
}

Write-Output "--- Users with user_role = 2 (or all staff) ---"
$staff = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/users?user_role=eq.2" -Headers $headers -Method Get
$staff | Format-Table -AutoSize

Write-Output "--- Testing other table name candidates for Products/Destinations/Wallet ---"
$candidates = @(
  "product", "products", "item", "items", "destination", "destinations", "country", "countries",
  "plan", "plans", "package", "packages", "bundle", "bundles", "sim", "sims", "esim", "esims",
  "wallet", "wallets", "wallet_transaction", "wallet_transactions", "transaction", "transactions",
  "inventory", "stock", "catalog", "sku", "skus", "order_item", "order_items", "order_details",
  "sales_target", "sales_targets", "rep_target", "rep_targets", "daily_sales", "monthly_sales",
  "voyx_products", "voyx_destinations", "product_details", "tbl_products"
)

foreach ($c in $candidates) {
    try {
        $res = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/${c}?limit=3" -Headers $headers -Method Get
        Write-Output ">>> FOUND TABLE: ${c} ($($res.Count) rows)"
        if ($res.Count -gt 0) {
            $res | Format-Table -AutoSize
        }
    } catch {
        $resp = $_.Exception.Response
        if ($resp) {
            $reader = New-Object System.IO.StreamReader($resp.GetResponseStream())
            $body = $reader.ReadToEnd()
            if ($body -match "'public\.([^']+)'") {
                Write-Output "Hint for ${c} -> $($Matches[1])"
            }
        }
    }
}
