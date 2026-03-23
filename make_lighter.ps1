$cssPath = "styles.css"
$css = Get-Content $cssPath -Raw

# Replace base color palette
$css = $css -replace '--bg-main: #0a0a0e;', '--bg-main: #131526;'
$css = $css -replace '--bg-secondary: #12121a;', '--bg-secondary: #1c1f36;'
$css = $css -replace '--bg-tertiary: #1a1a24;', '--bg-tertiary: #232742;'

# Replace text colors to have more vibrant slate undertones
$css = $css -replace '--text-secondary: #a0aab5;', '--text-secondary: #b0bbd6;'
$css = $css -replace '--text-muted: #6b7280;', '--text-muted: #828ca3;'

# Update glassmorphism parameters
$css = $css -replace '--glass-bg: rgba\(20, 20, 30, 0.6\);', '--glass-bg: rgba(30, 35, 60, 0.4);'
$css = $css -replace '--glass-border: rgba\(255, 255, 255, 0.05\);', '--glass-border: rgba(255, 255, 255, 0.08);'
$css = $css -replace 'rgba\(255, 255, 255, 0.05\)', 'var(--glass-border)'

# Update specific footer hardcoded colors to match new lighter navy
$css = $css -replace 'background: #0d1323;', 'background: #171b30;'
$css = $css -replace 'background: #151a2e;', 'background: #202640;'
$css = $css -replace 'color: #444;', 'color: #828ca3;'

# Append Aurora Ambient Globs to make it extremely modern
$auroraCSS = @"

/* ==========================================================================
   Ultra-Modern Aurora Background Glow
   ========================================================================== */
body::before {
    content: "";
    position: fixed;
    top: -15%;
    left: -15%;
    width: 60vw;
    height: 60vw;
    border-radius: 50%;
    background: radial-gradient(circle, rgba(0, 240, 255, 0.12) 0%, transparent 65%);
    filter: blur(90px);
    z-index: -2;
    pointer-events: none;
}
body::after {
    content: "";
    position: fixed;
    bottom: -15%;
    right: -15%;
    width: 60vw;
    height: 60vw;
    border-radius: 50%;
    background: radial-gradient(circle, rgba(255, 0, 127, 0.1) 0%, transparent 65%);
    filter: blur(90px);
    z-index: -2;
    pointer-events: none;
}

.service-card, .portfolio-card, .testimonial-card {
    background: var(--glass-bg);
    backdrop-filter: blur(12px);
    border: 1px solid var(--glass-border);
    box-shadow: 0 8px 32px rgba(0, 0, 0, 0.15);
}
"@

$css = $css + "`n" + $auroraCSS

Set-Content -Path $cssPath -Value $css -Encoding UTF8
