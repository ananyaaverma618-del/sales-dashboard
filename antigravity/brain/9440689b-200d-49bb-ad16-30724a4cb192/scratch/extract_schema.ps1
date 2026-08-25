$supabaseUrl = "https://ozrdioqwwxdfammkcbhx.supabase.co"
$apiKey = "eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Im96cmRpb3F3d3hkZmFtbWtjYmh4Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODM4MzQyMzksImV4cCI6MjA5OTQxMDIzOX0.li0E_69HvOGfvQ4UMMBiwRKFisHvmwKtm4bE-BCbTdU"

# Test a wide range of strings
$testWords = @(
  "a","b","c","d","e","f","g","h","i","j","k","l","m","n","o","p","q","r","s","t","u","v","w","x","y","z",
  "aa","ba","ca","da","ea","fa","ga","ha","ia","ja","ka","la","ma","na","oa","pa","qa","ra","sa","ta","ua","va","wa","xa","ya","za",
  "us","pr","or","wa","de","co","cu","em","re","sa","tr","se","pl","ca","da","me","st"
)

$hints = @{}
$existing = @{}

foreach ($w in $testWords) {
    $url = "$supabaseUrl/rest/v1/$w"
    try {
        $req = [System.Net.HttpWebRequest]::Create($url)
        $req.Headers.Add("apikey", $apiKey)
        $req.Headers.Add("Authorization", "Bearer $apiKey")
        $req.Method = "GET"
        $resp = $req.GetResponse()
        $existing[$w] = $true
        $resp.Close()
    } catch [System.Net.WebException] {
        $resp = $_.Exception.Response
        if ($resp) {
            $reader = New-Object System.IO.StreamReader($resp.GetResponseStream())
            $body = $reader.ReadToEnd()
            if ($body -match "'public\.([^']+)'") {
                $hints[$Matches[1]] = $true
            }
        }
    }
}

Write-Output "Directly accessible tables:"
$existing.Keys | ForEach-Object { Write-Output "  * $_" }

Write-Output "`nDiscovered tables from PostgREST schema hints:"
$hints.Keys | ForEach-Object { Write-Output "  * $_" }
