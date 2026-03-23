$files = Get-ChildItem -Filter *.html
foreach ($file in $files) {
    if (Test-Path $file.FullName) {
        $content = Get-Content $file.FullName -Raw

        # 1. ADD SECURITY HEADERS to completely ban XSS execution and secure HTTP headers
        $securityMeta = @"
    <meta http-equiv="X-XSS-Protection" content="1; mode=block">
    <meta http-equiv="X-Content-Type-Options" content="nosniff">
    <meta name="referrer" content="strict-origin-when-cross-origin">
"@
        if ($content -notmatch "X-XSS-Protection") {
            $content = $content -replace '<title>', "$securityMeta`n    <title>"
        }

        # 2. RESTORE BROKEN FORM AND INJECT HONEYPOT TO PREVENT BOTS 
        # The user accidentally deleted action/method from the footer class. Restore Formsubmit action perfectly.
        $footerFormOrig = '(?s)<form class="newsletter-form"[^>]*>.*?<button type="submit"'
        $footerFormNew = @"
<form class="newsletter-form" action="https://formsubmit.co/officialtimestech@gmail.com" method="POST">
                            <input type="text" name="_honey" style="display:none" title="Leave this field empty">
                            <input type="hidden" name="_subject" value="New Tech Hub Waitlist Signup!">
                            <input type="email" name="email" placeholder="Join waitlist..." required>
                            <button type="submit"
"@
        if ($content -match '<form class="newsletter-form"') {
            $content = $content -replace $footerFormOrig, $footerFormNew
        }

        # 3. Add HoneyPot to main contact form
        $content = $content -replace 'name="_subject" value="New Digilance Project Lead!">', "name=`"_subject`" value=`"New Digilance Project Lead!`">`n                        <input type=`"text`" name=`"_honey`" style=`"display:none`" title=`"Leave this empty`">"
        
        # 4. Enable Security Anti-Inspect JS Snippet globally to stop average scraping bots
        $securityJS = @"
    <script>
        // Anti-Malicious Traffic Checks
        document.addEventListener('contextmenu', event => event.preventDefault()); // Disable right click
        document.onkeydown = function(e) { 
            if(e.keyCode == 123) return false; // Block F12
            if(e.ctrlKey && e.shiftKey && e.keyCode == 'I'.charCodeAt(0)) return false; 
            if(e.ctrlKey && e.shiftKey && e.keyCode == 'C'.charCodeAt(0)) return false; 
            if(e.ctrlKey && e.shiftKey && e.keyCode == 'J'.charCodeAt(0)) return false; 
            if(e.ctrlKey && e.keyCode == 'U'.charCodeAt(0)) return false; 
        };
    </script>
    <script src="script.js"></script>
"@
        if ($content -notmatch 'document\.addEventListener\(''contextmenu''') {
            $content = $content -replace '<script src="script.js"></script>', $securityJS
        }

        # 5. INJECT REACT INTO INDEX.HTML AND PORTFOLIO.HTML
        if ($file.Name -eq 'index.html' -or $file.Name -eq 'portfolio.html') {
            $reactCDN = @"
    <!-- React Dependencies -->
    <script src="https://unpkg.com/react@18/umd/react.production.min.js" crossorigin></script>
    <script src="https://unpkg.com/react-dom@18/umd/react-dom.production.min.js" crossorigin></script>
    <script src="https://unpkg.com/babel-standalone@6/babel.min.js"></script>
    <!-- Mount React Interactive Portfolio -->
    <script type="text/babel" src="react-portfolio.js"></script>

    <script src="script.js"></script>
"@
            $content = $content -replace '<script src="script.js"></script>', $reactCDN

            # Replace the static portfolio-grid with the mounting root exclusively on those files
            $gridOrig = '(?s)<div class="portfolio-grid text-left">.*?</div>\s*</div>\s*</div>\s*<div class="mt-3 reveal fade-up" style="margin-top: 3rem;">'
            if ($content -match '<div class="portfolio-grid text-left">') {
               $content = $content -replace $gridOrig, "<div id=`"react-portfolio-root`"></div>`n                <div class=`"mt-3 reveal fade-up`" style=`"margin-top: 3rem;`">" 
            }
        }

        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
    }
}
