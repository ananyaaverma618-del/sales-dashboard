$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

$headers = @{
    "apikey" = $apiKey
    "Authorization" = "Bearer $apiKey"
}

$cols = @(
  "id", "product_id", "destination_id", "product_name", "destination_name", "name", 
  "title", "country", "country_name", "code", "iso", "iso2", "iso3", "region", 
  "price", "cost", "amount", "data_amount", "validity", "type", "category",
  "created_at", "updated_at", "status", "is_active", "currency", "image", "flag"
)

foreach ($tbl in @("products", "destinations")) {
    Write-Output "--- Testing columns for $tbl ---"
    $valid = @()
    foreach ($col in $cols) {
        try {
            $url = "$supabaseUrl/rest/v1/${tbl}?select=${col}&limit=1"
            $r = Invoke-RestMethod -Uri $url -Headers $headers -Method Get
            $valid += $col
        } catch {}
    }
    Write-Output "Valid columns for $tbl : $($valid -join ', ')"
}
