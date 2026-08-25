$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
}

Write-Output "--- Latest 15 orders ---"
$latest = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/orders?select=*&order=order_date_time.desc,order_no.desc&limit=15" -Headers $headers -Method Get
$latest | Format-Table -AutoSize

Write-Output "--- Earliest 15 orders ---"
$earliest = Invoke-RestMethod -Uri "$supabaseUrl/rest/v1/orders?select=*&order=order_date_time.asc,order_no.asc&limit=15" -Headers $headers -Method Get
$earliest | Format-Table -AutoSize
