$cssPath = "styles.css"
$css = Get-Content $cssPath -Raw

# Update brand logo in navbar
$oldBrandLogo = '(?s)\.brand-logo \{.*?\}'
$newBrandLogo = @"
.brand-logo {
    height: 44px;
    width: auto;
    background: #ffffff;
    padding: 4px 10px;
    border-radius: 6px; 
    box-shadow: 0 4px 15px rgba(0, 0, 0, 0.2);
    transition: var(--transition-normal);
}
"@
$css = $css -replace $oldBrandLogo, $newBrandLogo

# Update footer wrapper to not be a circle
$oldFooterWrapper = '(?s)\.brand-col \.footer-logo-wrapper \{.*?\n\}'
$newFooterWrapper = @"
.brand-col .footer-logo-wrapper {
    width: auto;
    height: auto;
    background: transparent;
    border: none;
    border-radius: 0;
    display: inline-block;
    margin-bottom: 1.5rem;
    box-shadow: none;
}
"@
$css = $css -replace $oldFooterWrapper, $newFooterWrapper

# Update footer inside image
$oldFooterLogo = '(?s)\.brand-col \.footer-logo \{.*?\n\}'
$newFooterLogo = @"
.brand-col .footer-logo {
    height: 50px;
    background: #ffffff;
    padding: 6px 12px;
    border-radius: 6px;
    filter: none;
    margin-bottom: 0;
}
"@
$css = $css -replace $oldFooterLogo, $newFooterLogo

Set-Content -Path $cssPath -Value $css -Encoding UTF8
