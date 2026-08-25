$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
}

Write-Output "--- 1. Querying users table ---"
try {
    $users = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/users?select=*" -Headers $headers -Method Get
    Write-Output "Users count: $($users.Count)"
    $users | Select-Object -First 15 | Format-Table -AutoSize
} catch {
    Write-Output "users error: $_"
}

Write-Output "`n--- 2. Checking other potential tables ---"
$checkList = @("products", "destinations", "countries", "sales_reps", "targets", "wallets", "transactions", "wallet_transactions", "daily_summary", "monthly_summary", "settings", "admins", "categories", "plans", "packages")
foreach ($tbl in $checkList) {
    try {
        $res = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/$tbl?select=*" -Headers $headers -Method Get
        Write-Output "Table [$tbl] found! Count: $($res.Count)"
        if ($res.Count -gt 0) {
            $res | Select-Object -First 5 | Format-Table -AutoSize
        }
    } catch {
        # ignore
    }
}
