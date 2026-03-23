$oldHtml = '(?s)<div class="logo-slide-track">.*?</div>\s*</div>'
$newHtml = @"
<div class="logo-slide-track">
                            <div class="slide"><img src="assets/images/Client1.jpg" alt="Client 1"></div>
                            <div class="slide"><img src="assets/images/Client2.jpg" alt="Client 2"></div>
                            <div class="slide"><img src="assets/images/Client3.png" alt="Client 3"></div>
                            <div class="slide"><img src="assets/images/Client4.png" alt="Client 4"></div>
                            <div class="slide"><img src="assets/images/Client5.jpg" alt="Client 5"></div>
                            <!-- Duplicates for seamless looping -->
                            <div class="slide"><img src="assets/images/Client1.jpg" alt="Client 1"></div>
                            <div class="slide"><img src="assets/images/Client2.jpg" alt="Client 2"></div>
                            <div class="slide"><img src="assets/images/Client3.png" alt="Client 3"></div>
                            <div class="slide"><img src="assets/images/Client4.png" alt="Client 4"></div>
                            <div class="slide"><img src="assets/images/Client5.jpg" alt="Client 5"></div>
                        </div>
                    </div>
"@

$files = Get-ChildItem -Filter *.html
foreach ($file in $files) {
    if (Test-Path $file.FullName) {
        $content = Get-Content $file.FullName -Raw
        $content = $content -replace $oldHtml, $newHtml
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
    }
}

$cssPath = "styles.css"
$css = Get-Content $cssPath -Raw

$css = $css -replace 'width: calc\(200px \* 16\); /\* 8 slides \* 2 \*/', 'width: calc(200px * 10); /* 5 slides * 2 */'
$css = $css -replace '100% \{ transform: translateX\(calc\(-200px \* 8\)\); \}', '100% { transform: translateX(calc(-200px * 5)); }'

$cssAppend = @"

/* Client Image Logos Slider Styling */
.slide img {
    max-width: 150px;
    max-height: 70px;
    object-fit: contain;
    filter: grayscale(100%) opacity(0.6);
    transition: var(--transition-fast);
}
.slide:hover img {
    filter: grayscale(0%) opacity(1);
    transform: scale(1.1);
}
"@
$css = $css + "`n" + $cssAppend
Set-Content -Path $cssPath -Value $css -Encoding UTF8
