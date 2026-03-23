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
                            <li><a href="services.html"><i class="ri-arrow-right-s-line"></i> Custom Software</a></li>
                            <li><a href="services.html"><i class="ri-arrow-right-s-line"></i> Web Development</a></li>
                            <li><a href="services.html"><i class="ri-arrow-right-s-line"></i> Mobile Solutions</a></li>
                            <li><a href="services.html"><i class="ri-arrow-right-s-line"></i> Cloud & DevOps</a></li>
                            <li><a href="services.html"><i class="ri-arrow-right-s-line"></i> Cybersecurity</a></li>
                            <li><a href="services.html"><i class="ri-arrow-right-s-line"></i> Data Analytics</a></li>
                        </ul>
                    </div>
                    <!-- Column 3 -->
                    <div class="footer-col links-col">
                        <h4 class="footer-heading">Company</h4>
                        <ul class="footer-links-list">
                            <li><a href="about.html"><i class="ri-arrow-right-s-line"></i> About Us</a></li>
                            <li><a href="#"><i class="ri-arrow-right-s-line"></i> Our Team</a></li>
                            <li><a href="#"><i class="ri-arrow-right-s-line"></i> Careers</a></li>
                            <li><a href="portfolio.html"><i class="ri-arrow-right-s-line"></i> Case Studies</a></li>
                            <li><a href="#"><i class="ri-arrow-right-s-line"></i> Blog</a></li>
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
                <p>&copy; 2024 Digilance Global. All rights reserved.</p>
                <div class="bottom-links">
                    <a href="#">Privacy Policy</a> <span class="dot-separator">&bull;</span>
                    <a href="#">Terms of Service</a> <span class="dot-separator">&bull;</span>
                    <a href="#">Cookie Policy</a>
                </div>
            </div>
        </div>
    </footer>
"@

$cssBlock = @"

/* ==========================================================================
   Redesigned Enhanced Footer
   ========================================================================== */
.footer {
    background: var(--bg-main);
    padding: 2rem 0;
    margin-top: 4rem;
}
.footer-wrapper {
    background: #0d1323;
    border: 1px solid rgba(255, 255, 255, 0.05);
    border-radius: 24px;
    padding: 4rem;
    margin-bottom: 2rem;
}
.footer-top {
    display: grid;
    grid-template-columns: 3fr 2fr 2fr 3fr;
    gap: 4rem;
    text-align: left;
}
.brand-col .footer-logo-wrapper {
    width: 60px;
    height: 60px;
    background: rgba(0, 100, 255, 0.1);
    border: 1px solid rgba(0, 100, 255, 0.2);
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin-bottom: 1.5rem;
    box-shadow: 0 0 20px rgba(0, 100, 255, 0.1);
}
.brand-col .footer-logo {
    height: 30px;
    filter: none;
    border-radius: 0;
    margin-bottom: 0;
}
.brand-col .footer-logo:hover {
    filter: none;
}
.footer-desc {
    color: var(--text-secondary);
    font-size: 0.95rem;
    line-height: 1.6;
    margin-bottom: 2rem;
}
.contact-list {
    display: grid;
    gap: 1.25rem;
}
.contact-list li {
    display: flex;
    align-items: center;
    gap: 1rem;
    color: var(--text-secondary);
    font-size: 0.9rem;
}
.contact-list i {
    color: #4285F4;
    font-size: 1.1rem;
}

.footer-heading {
    color: #fff;
    font-size: 1.1rem;
    font-weight: 600;
    margin-bottom: 1.5rem;
    position: relative;
    padding-bottom: 0.5rem;
    display: inline-block;
}
.footer-heading::after {
    content: '';
    position: absolute;
    bottom: 0;
    left: 0;
    width: 25px;
    height: 2px;
    background: #4285F4;
}
.mt-4 { margin-top: 2rem !important; }

.footer-links-list {
    display: grid;
    gap: 1rem;
}
.footer-links-list a {
    color: var(--text-secondary);
    font-size: 0.9rem;
    display: flex;
    align-items: center;
    gap: 0.5rem;
    transition: var(--transition-fast);
}
.footer-links-list a i {
    color: #4285F4;
    font-size: 1.1rem;
}
.footer-links-list a:hover {
    color: var(--accent-primary);
    transform: translateX(5px);
}

.newsletter-form {
    display: flex;
    margin-top: 1.5rem;
    border-radius: 8px;
    overflow: hidden;
    border: 1px solid rgba(255, 255, 255, 0.1);
}
.newsletter-form input {
    background: #151a2e;
    border: none;
    padding: 0.8rem 1.2rem;
    color: #fff;
    width: 100%;
    outline: none;
    font-size: 0.9rem;
}
.newsletter-form button {
    background: #4285F4;
    color: #fff;
    border: none;
    padding: 0 1.2rem;
    cursor: pointer;
    font-size: 1.1rem;
    transition: var(--transition-fast);
}
.newsletter-form button:hover {
    background: #2b6bdd;
}

.social-icons {
    display: flex;
    gap: 0.8rem;
}
.social-icons a {
    width: 38px;
    height: 38px;
    background: #151a2e;
    border: 1px solid rgba(255, 255, 255, 0.05);
    border-radius: 8px;
    display: flex;
    align-items: center;
    justify-content: center;
    color: var(--text-secondary);
    transition: var(--transition-fast);
}
.social-icons a:hover {
    background: rgba(0, 100, 255, 0.2);
    color: #4285F4;
    transform: translateY(-3px);
}

.footer-bottom {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding-top: 1.5rem;
    border-top: 1px solid rgba(255, 255, 255, 0.05);
    color: var(--text-muted);
    font-size: 0.85rem;
}
.bottom-links {
    display: flex;
    align-items: center;
    gap: 0.8rem;
}
.bottom-links a {
    color: var(--text-muted);
}
.bottom-links a:hover {
    color: var(--text-primary);
}
.dot-separator {
    color: rgba(255, 255, 255, 0.2);
}

@media (max-width: 1024px) {
    .footer-top { grid-template-columns: 1fr 1fr; gap: 3rem; }
    .footer-wrapper { padding: 3rem 2rem; }
}
@media (max-width: 768px) {
    .footer-top { grid-template-columns: 1fr; }
    .footer-bottom { flex-direction: column; gap: 1rem; text-align: center; }
}
"@

Add-Content -Path "styles.css" -Value $cssBlock

$files = Get-ChildItem -Filter *.html
foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    $content = $content -replace '(?s)<footer class="footer">.*?</footer>', $footerHtml
    
    # Only inject favicon if it doesn't already exist
    if ($content -notmatch 'rel="icon"') {
        $content = $content -replace '</head>', "    <link rel=`"icon`" type=`"image/png`" href=`"assets/images/logo.png`">`r`n</head>"
    }
    
    Set-Content -Path $file.FullName -Value $content -Encoding UTF8
}
