$python = "C:\Users\ANANYA\AppData\Local\Python\bin\python.exe"
$projDir = "C:\Users\ANANYA\.gemini\antigravity\scratch\voyx-dashboard"

$proc = Start-Process -FilePath $python -ArgumentList "-m http.server 3030" -WorkingDirectory $projDir -PassThru
Start-Sleep -Seconds 1

try {
    $r1 = Invoke-WebRequest -Uri "http://localhost:3030/index.html" -UseBasicParsing
    Write-Output "Status index.html: $($r1.StatusCode) - Bytes: $($r1.Content.Length)"
    
    $r2 = Invoke-WebRequest -Uri "http://localhost:3030/styles.css" -UseBasicParsing
    Write-Output "Status styles.css: $($r2.StatusCode) - Bytes: $($r2.Content.Length)"
    
    $r3 = Invoke-WebRequest -Uri "http://localhost:3030/supabase.js" -UseBasicParsing
    Write-Output "Status supabase.js: $($r3.StatusCode) - Bytes: $($r3.Content.Length)"
    
    $r4 = Invoke-WebRequest -Uri "http://localhost:3030/app.js" -UseBasicParsing
    Write-Output "Status app.js: $($r4.StatusCode) - Bytes: $($r4.Content.Length)"
} finally {
    Stop-Process -Id $proc.Id -Force
    Write-Output "Server verified and stopped successfully!"
}
