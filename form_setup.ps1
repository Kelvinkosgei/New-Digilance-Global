# 1. Update contact.html
$contactHtml = Get-Content 'contact.html' -Raw
$contactHtml = $contactHtml -replace 'hello@digilance\.com', 'officialtimestech@gmail.com'
$contactHtml = $contactHtml -replace 'Innovation Hub, Tech District', 'Eldoret, Kenya'
$contactHtml = $contactHtml -replace 'action="https://formspree\.io/f/your_endpoint_here" method="POST"', 'action="https://formsubmit.co/officialtimestech@gmail.com" method="POST"'
$contactHtml = $contactHtml -replace 'onsubmit="event\.preventDefault\(\)"', ''
Set-Content -Path 'contact.html' -Value $contactHtml -Encoding UTF8

# 2. Update Newsletter Forms across ALL HTML files
$files = Get-ChildItem -Filter *.html
foreach ($file in $files) {
    if (Test-Path $file.FullName) {
        $content = Get-Content $file.FullName -Raw
        $content = $content -replace '<form class="newsletter-form" onsubmit="event\.preventDefault\(\)">', '<form class="newsletter-form" action="https://formsubmit.co/officialtimestech@gmail.com" method="POST">'
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
    }
}

# 3. Remove Javascript simulated fake submission which prevents true form submittal
$scriptJs = Get-Content 'script.js' -Raw
$pattern = '(?s)// Contact Form Submission \(Simulated\).*?\}\);'
$scriptJs = $scriptJs -replace $pattern, ''
Set-Content -Path 'script.js' -Value $scriptJs -Encoding UTF8
