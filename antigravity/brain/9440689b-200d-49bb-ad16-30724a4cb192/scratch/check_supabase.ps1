$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
}

Write-Output "--- Testing OpenAPI Root ---"
try {
    $res = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/" -Headers $headers -Method Get
    Write-Output "Swagger / OpenAPI definitions:"
    $res.definitions.PSObject.Properties.Name
} catch {
    Write-Output "Error querying root: $_"
}

Write-Output "`n--- Testing specific table guesses if needed ---"
$candidateTables = @("sales", "orders", "leaderboard", "destinations", "performance", "daily_summary", "monthly_summary", "wallet", "users", "sales_reps")

foreach ($t in $candidateTables) {
    try {
        $data = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/$t?limit=5" -Headers $headers -Method Get
        Write-Output "Table [$t] exists! Row count sample: $($data.Count)"
        if ($data.Count -gt 0) {
            $data[0] | ConvertTo-Json -Depth 3
        }
    } catch {
        # table might not exist
    }
}
