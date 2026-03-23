$pattern = '(?s)\s*(?:<!-- Divider[^>]*>\s*)?<div class="section-divider">.*?</div>'

$files = Get-ChildItem -Filter *.html
foreach ($file in $files) {
    if (Test-Path $file.FullName) {
        $content = Get-Content $file.FullName -Raw
        $content = $content -replace $pattern, ''
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
    }
}
