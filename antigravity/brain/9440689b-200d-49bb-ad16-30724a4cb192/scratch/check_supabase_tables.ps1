$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
}

$candidates = @(
    "voyx", "voyx_dashboard", "dashboard", "dashboard_data", "sales", "sales_rep", "sales_reps", 
    "salesrep", "salesreps", "orders", "order", "daily_summary", "monthly_summary", "daily_leaderboard", 
    "leaderboard", "destinations", "top_destinations", "performance", "today_performance", 
    "wallet", "wallet_summary", "summary", "stats", "metrics", "analytics", "data", "records",
    "users", "reps", "targets", "countries", "sales_data", "revenue", "daily_sales", "monthly_sales"
)

foreach ($t in $candidates) {
    try {
        $uri = "$supabaseUrl/rest/v1/$t?select=*"
        $res = Invoke-RestMethod -Uri $uri -Headers $headers -Method Get
        Write-Output "FOUND TABLE: $t (count: $($res.Count))"
        if ($res.Count -gt 0) {
            $sample = $res | Select-Object -First 2 | ConvertTo-Json -Depth 4
            Write-Output "Sample data from $t : $sample"
        }
    } catch {
        # not found or error
        $msg = $_.Exception.Message
        if ($msg -notmatch "404") {
            # Write-Output "$t: $msg"
        }
    }
}

Write-Output "Testing RPC functions..."
$rpcs = @("get_dashboard_data", "get_dashboard", "dashboard", "get_stats", "get_leaderboard")
foreach ($r in $rpcs) {
    try {
        $res = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/rpc/$r" -Headers $headers -Method Post -Body "{}" -ContentType "application/json"
        Write-Output "FOUND RPC: $r"
        $res | ConvertTo-Json -Depth 4
    } catch {}
}
