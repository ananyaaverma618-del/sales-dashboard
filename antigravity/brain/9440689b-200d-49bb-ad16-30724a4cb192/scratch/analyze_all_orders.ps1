$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
}

# Let's fetch all 2831 orders in chunks of 1000
$allOrders = @()
$offset = 0
$limit = 1000

while ($true) {
    $url = "$supabaseUrl/rest/v1/orders?select=order_no,order_date_time,user_id,product_id,amount,discount_amount,created_by&order=order_date_time.asc&offset=$offset&limit=$limit"
    $batch = Invoke-RestMethod -Uri $url -Headers $headers -Method Get
    if ($batch.Count -eq 0) { break }
    $allOrders += $batch
    $offset += $batch.Count
    if ($batch.Count -lt $limit) { break }
}

Write-Output "Total downloaded orders: $($allOrders.Count)"

# Group by Month
$byMonth = $allOrders | Group-Object { $_.order_date_time.Substring(0, 7) } | Select-Object Name, Count | Sort-Object Name
Write-Output "`nOrders count by Month:"
$byMonth | Format-Table -AutoSize

# Rep stats for latest month
$latestMonth = $byMonth[-1].Name
Write-Output "`nLatest Month is: $latestMonth"
$latestMonthOrders = $allOrders | Where-Object { $_.order_date_time.StartsWith($latestMonth) }
Write-Output "Total orders in $latestMonth : $($latestMonthOrders.Count)"

# Group by Rep in latest month
$repStats = $latestMonthOrders | Group-Object created_by | Select-Object Name, Count, @{Name="Revenue"; Expression={($_.Group | Measure-Object -Property amount -Sum).Sum}}, @{Name="NetRevenue"; Expression={($_.Group | ForEach-Object { $_.amount - $_.discount_amount } | Measure-Object -Sum).Sum}} | Sort-Object Count -Descending
Write-Output "`nSales rep stats in $latestMonth :"
$repStats | Format-Table -AutoSize
