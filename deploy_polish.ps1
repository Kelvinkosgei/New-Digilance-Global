$files = Get-ChildItem -Filter *.html

foreach ($file in $files) {
    $content = Get-Content $file.FullName -Raw
    
    # Add loading lazy to all images except hero backgrounds and logo
    $content = $content -replace '<img src="assets/images/(about|portfolio|service)([^"]*)" alt="([^"]*)">', '<img src="assets/images/$1$2" alt="$3" loading="lazy">'
    $content = $content -replace '<img src="assets/images/(about|portfolio|service)([^"]*)" alt="([^"]*)" class="([^"]*)">', '<img src="assets/images/$1$2" alt="$3" class="$4" loading="lazy">'
    
    # Fix forms to have an action endpoint ready for Formspree or similar
    $content = $content -replace '<form id="contactForm" class="contact-form">', '<form id="contactForm" class="contact-form" action="https://formspree.io/f/your_endpoint_here" method="POST">'
    $content = $content -replace '<form class="newsletter-form" onsubmit="event.preventDefault()">', '<form class="newsletter-form" action="https://formspree.io/f/your_endpoint_here" method="POST">'
    
    # Fix empty hashes in footer that would cause page jumps
    $content = $content -replace 'href="#"', 'href="javascript:void(0);"'
    
    Set-Content -Path $file.FullName -Value $content -Encoding UTF8
}
