$footerHtml = @"
    <footer class="footer">
        <div class="container">
            <div class="footer-wrapper">
                <div class="footer-top">
                    <!-- Column 1 -->
                    <div class="footer-col brand-col">
                        <div class="footer-logo-wrapper">
                            <img src="assets/images/logo.png" alt="Digilance Logo" class="footer-logo">
                        </div>
                        <p class="footer-desc">Transforming businesses through innovative technology solutions and digital excellence.</p>
                        <ul class="contact-list">
                            <li><i class="ri-mail-fill"></i> info@digilanceglobal.com</li>
                            <li><i class="ri-phone-fill"></i> +1 (555) 123-4567</li>
                            <li><i class="ri-map-pin-2-fill"></i> San Francisco, CA 94102</li>
                        </ul>
                    </div>
                    <!-- Column 2 -->
                    <div class="footer-col links-col">
                        <h4 class="footer-heading">Services</h4>
                        <ul class="footer-links-list">
                            <li><a href="services.html"><i class="ri-arrow-right-s-line"></i> Web Development</a></li>
                            <li><a href="services.html"><i class="ri-arrow-right-s-line"></i> Mobile App Dev</a></li>
                            <li><a href="services.html"><i class="ri-arrow-right-s-line"></i> UI/UX Design</a></li>
                            <li><a href="services.html"><i class="ri-arrow-right-s-line"></i> Creative & Graphics</a></li>
                            <li><a href="services.html"><i class="ri-arrow-right-s-line"></i> Business Automation</a></li>
                            <li><a href="services.html"><i class="ri-arrow-right-s-line"></i> Digital Consulting</a></li>
                        </ul>
                    </div>
                    <!-- Column 3 -->
                    <div class="footer-col links-col">
                        <h4 class="footer-heading">Company</h4>
                        <ul class="footer-links-list">
                            <li><a href="index.html"><i class="ri-arrow-right-s-line"></i> Home</a></li>
                            <li><a href="about.html"><i class="ri-arrow-right-s-line"></i> About</a></li>
                            <li><a href="services.html"><i class="ri-arrow-right-s-line"></i> Services</a></li>
                            <li><a href="portfolio.html"><i class="ri-arrow-right-s-line"></i> Portfolio</a></li>
                            <li><a href="testimonials.html"><i class="ri-arrow-right-s-line"></i> Clients</a></li>
                            <li><a href="contact.html"><i class="ri-arrow-right-s-line"></i> Contact</a></li>
                        </ul>
                    </div>
                    <!-- Column 4 -->
                    <div class="footer-col subscribe-col">
                        <h4 class="footer-heading">Newsletter</h4>
                        <p class="footer-desc">Stay updated with our latest insights and tech trends.</p>
                        <form class="newsletter-form" onsubmit="event.preventDefault()">
                            <input type="email" placeholder="Enter your email" required>
                            <button type="submit"><i class="ri-send-plane-fill"></i></button>
                        </form>
                        <h4 class="footer-heading mt-4">Follow Us</h4>
                        <div class="social-icons">
                            <a href="#"><i class="ri-linkedin-fill"></i></a>
                            <a href="#"><i class="ri-twitter-fill"></i></a>
                            <a href="#"><i class="ri-github-fill"></i></a>
                            <a href="#"><i class="ri-instagram-line"></i></a>
                        </div>
                    </div>
                </div>
            </div>
            <div class="footer-bottom">
                <p>&copy; 2026 Digilance Global. All rights reserved.</p>
                <div class="bottom-links">
                    <a href="#">Privacy Policy</a> <span class="dot-separator">&bull;</span>
                    <a href="#">Terms of Service</a> <span class="dot-separator">&bull;</span>
                    <a href="#">Cookie Policy</a>
                </div>
            </div>
        </div>
    </footer>
"@

$files = Get-ChildItem -Filter *.html
foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    $content = $content -replace '(?s)<footer class="footer">.*?</footer>', $footerHtml
    Set-Content -Path $file.FullName -Value $content -Encoding UTF8
}
