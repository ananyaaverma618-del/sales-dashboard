$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
    "Prefer" = "count=exact"
}

# 1. Check count of orders
$req = [System.Net.HttpWebRequest]::Create("$supabaseUrl/rest/v1/orders?select=order_no&limit=1")
$req.Headers.Add("apikey", $apiKey)
$req.Headers.Add("Authorization", "Bearer $apiKey")
$req.Headers.Add("Prefer", "count=exact")
$resp = $req.GetResponse()
$cr = $resp.Headers["Content-Range"]
Write-Output "Orders Content-Range / Count: $cr"
$resp.Close()

# 2. Check products table schema & data
Write-Output "--- Products Table ---"
try {
    $req2 = [System.Net.HttpWebRequest]::Create("$supabaseUrl/rest/v1/products?select=*")
    $req2.Headers.Add("apikey", $apiKey)
    $req2.Headers.Add("Authorization", "Bearer $apiKey")
    $req2.Headers.Add("Prefer", "count=exact")
    $resp2 = $req2.GetResponse()
    $cr2 = $resp2.Headers["Content-Range"]
    Write-Output "Products count: $cr2"
    $reader2 = New-Object System.IO.StreamReader($resp2.GetResponseStream())
    $prodData = $reader2.ReadToEnd()
    Write-Output "Products Data: $prodData"
    $resp2.Close()
} catch {
    Write-Output "Products error: $_"
}

# 3. Check destinations table
Write-Output "--- Destinations Table ---"
try {
    $req3 = [System.Net.HttpWebRequest]::Create("$supabaseUrl/rest/v1/destinations?select=*")
    $req3.Headers.Add("apikey", $apiKey)
    $req3.Headers.Add("Authorization", "Bearer $apiKey")
    $req3.Headers.Add("Prefer", "count=exact")
    $resp3 = $req3.GetResponse()
    $cr3 = $resp3.Headers["Content-Range"]
    Write-Output "Destinations count: $cr3"
    $reader3 = New-Object System.IO.StreamReader($resp3.GetResponseStream())
    $destData = $reader3.ReadToEnd()
    Write-Output "Destinations Data: $destData"
    $resp3.Close()
} catch {
    Write-Output "Destinations error: $_"
}
