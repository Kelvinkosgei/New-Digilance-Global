$lines = Get-Content 'testimonials.html'
$newLines = $lines[0..43] + $lines[69..($lines.Length-1)]
Set-Content -Path 'testimonials.html' -Value ($newLines -join "`r`n") -Encoding UTF8
