$cssAddition = @"

/* ==========================================================================
   Digilance Tech Hub & Floating WhatsApp
   ========================================================================== */
.whatsapp-float {
    position: fixed;
    width: 60px;
    height: 60px;
    bottom: 40px;
    right: 40px;
    background-color: #25d366;
    color: #FFF;
    border-radius: 50px;
    text-align: center;
    font-size: 35px;
    box-shadow: 0 4px 15px rgba(37, 211, 102, 0.4);
    z-index: 1000;
    display: flex;
    align-items: center;
    justify-content: center;
    transition: var(--transition-fast);
    animation: pulse-green 2s infinite;
}

.whatsapp-float:hover {
    background-color: #128C7E;
    color: #fff;
    transform: scale(1.1);
}

@keyframes pulse-green {
    0% { box-shadow: 0 0 0 0 rgba(37, 211, 102, 0.7); }
    70% { box-shadow: 0 0 0 15px rgba(37, 211, 102, 0); }
    100% { box-shadow: 0 0 0 0 rgba(37, 211, 102, 0); }
}

@media (max-width: 768px) {
    .whatsapp-float {
        width: 55px;
        height: 55px;
        bottom: 25px;
        right: 25px;
        font-size: 32px;
    }
}

.tech-hub-badge {
    display: inline-flex;
    align-items: center;
    gap: 8px;
    background: rgba(0, 240, 255, 0.1);
    border: 1px solid rgba(0, 240, 255, 0.2);
    padding: 6px 14px;
    border-radius: 50px;
    color: var(--primary-color);
    font-size: 0.85rem;
    font-weight: 600;
}
.pulse-dot {
    width: 8px;
    height: 8px;
    background: var(--primary-color);
    border-radius: 50%;
    animation: pulse-dot 1.5s infinite;
}
@keyframes pulse-dot {
    0% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(0, 240, 255, 0.7); }
    70% { transform: scale(1); box-shadow: 0 0 0 6px rgba(0, 240, 255, 0); }
    100% { transform: scale(0.95); box-shadow: 0 0 0 0 rgba(0, 240, 255, 0); }
}
"@

Add-Content -Path "styles.css" -Value $cssAddition

$whatsappHtml = @"
    <!-- Floating WhatsApp Icon -->
    <a href="https://wa.me/15551234567" class="whatsapp-float" target="_blank" rel="noopener noreferrer" aria-label="Chat on WhatsApp">
        <i class="ri-whatsapp-line"></i>
    </a>

    <script src="script.js"></script>
"@

$files = Get-ChildItem -Filter *.html
foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    
    # Replace Newsletter section exactly
    $oldNewsletter = '(?s)<h4 class="footer-heading">Newsletter</h4>\s*<p class="footer-desc">Stay updated with our latest insights and tech trends.</p>\s*<form class="newsletter-form" action="https://formspree.io/f/your_endpoint_here" method="POST">\s*<input type="email" placeholder="Enter your email" required>\s*<button type="submit"><i class="ri-send-plane-fill"></i></button>\s*</form>'
    
    $newTechHub = @"
<h4 class="footer-heading">Digilance Tech Hub</h4>
                        <div class="tech-hub-badge">
                            <span class="pulse-dot"></span> Coming Soon
                        </div>
                        <p class="footer-desc" style="margin-top: 1rem;">Join our exclusive community for developers and tech enthusiasts.</p>
                        <form class="newsletter-form" action="https://formspree.io/f/your_endpoint_here" method="POST">
                            <input type="email" placeholder="Join waitlist..." required>
                            <button type="submit"><i class="ri-send-plane-fill"></i></button>
                        </form>
"@
    
    $content = $content -replace $oldNewsletter, $newTechHub
    
    # Avoid duplicate whatsapp insertion
    if ($content -notmatch 'class="whatsapp-float"') {
        $content = $content -replace '<script src="script\.js"></script>', $whatsappHtml
    }
    
    Set-Content -Path $file.FullName -Value $content -Encoding UTF8
}
