$files = Get-ChildItem -Filter *.html
foreach ($file in $files) {
    if (Test-Path $file.FullName) {
        $content = Get-Content $file.FullName -Raw
        
        $content = $content -replace '\+1 \(555\) 123-4567', '+254 719 156 362'
        $content = $content -replace 'https://wa\.me/15551234567', 'https://wa.me/254719156362'
        $content = $content -replace 'info@digilanceglobal\.com', 'officialtimestech@gmail.com'
        $content = $content -replace 'San Francisco, CA 94102', 'Eldoret, Kenya'
        
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
    }
}
