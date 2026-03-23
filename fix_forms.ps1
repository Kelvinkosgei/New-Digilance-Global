$contact = Get-Content "contact.html" -Raw
$contact = $contact -replace 'id="name" placeholder=', 'id="name" name="name" placeholder='
$contact = $contact -replace 'id="email" placeholder=', 'id="email" name="email" placeholder='
$contact = $contact -replace '<select id="service" required>', '<select id="service" name="service" required>'
$contact = $contact -replace 'id="message" rows=', 'id="message" name="message" rows='
$contact = $contact -replace 'class="contact-form" action="https://formsubmit.co/officialtimestech@gmail.com" method="POST">', "class=`"contact-form`" action=`"https://formsubmit.co/officialtimestech@gmail.com`" method=`"POST`">`n                        <input type=`"hidden`" name=`"_captcha`" value=`"false`">`n                        <input type=`"hidden`" name=`"_subject`" value=`"New Digilance Project Lead!`">"
Set-Content "contact.html" -Value $contact -Encoding UTF8

$files = Get-ChildItem -Filter *.html
foreach ($file in $files) {
    if (Test-Path $file.FullName) {
        $content = Get-Content $file.FullName -Raw
        $content = $content -replace '<input type="email" placeholder="Join waitlist..." required>', '<input type="email" name="email" placeholder="Join waitlist..." required>'
        $content = $content -replace 'class="newsletter-form" action="https://formsubmit.co/officialtimestech@gmail.com" method="POST">', "class=`"newsletter-form`" action=`"https://formsubmit.co/officialtimestech@gmail.com`" method=`"POST`">`n                            <input type=`"hidden`" name=`"_subject`" value=`"New Tech Hub Waitlist Signup!`">"
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
    }
}
