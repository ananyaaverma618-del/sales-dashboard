$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
}

Write-Output "--- Destinations ---"
$dest = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/destinations?select=*" -Headers $headers -Method Get
Write-Output "Count: $($dest.Count)"
$dest | Format-Table -AutoSize

Write-Output "--- Products ---"
$prods = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/products?select=*" -Headers $headers -Method Get
Write-Output "Count: $($prods.Count)"
$prods | Select-Object -First 10 | Format-Table -AutoSize
