$pattern = '(?s)<h4 class="footer-heading">Newsletter</h4>.*?</form>'

$replacement = @"
<h4 class="footer-heading">Digilance Tech Hub</h4>
                        <div class="tech-hub-badge">
                            <span class="pulse-dot"></span> Coming Soon
                        </div>
                        <p class="footer-desc" style="margin-top: 1rem;">Join our exclusive community for developers and tech enthusiasts.</p>
                        <form class="newsletter-form" onsubmit="event.preventDefault()">
                            <input type="email" placeholder="Join waitlist..." required>
                            <button type="submit"><i class="ri-send-plane-fill"></i></button>
                        </form>
"@

$files = Get-ChildItem -Filter *.html
foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    $content = $content -replace $pattern, $replacement
    Set-Content -Path $file.FullName -Value $content -Encoding UTF8
}
