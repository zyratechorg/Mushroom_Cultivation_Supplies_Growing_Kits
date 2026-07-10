$files = Get-ChildItem -Path '.' -Filter '*.html'

foreach ($file in $files) {
    $content = Get-Content -Path $file.FullName -Raw
    
    $pattern = '(?i)<h2([^>]*)class="([^"]*)"([^>]*)>'
    
    $newContent = [System.Text.RegularExpressions.Regex]::Replace($content, $pattern, {
        param($match)
        $pre = $match.Groups[1].Value
        $classes = $match.Groups[2].Value
        $post = $match.Groups[3].Value
        
        $classes = $classes -replace '\bmb-[1-5]\b', ''
        $classes = $classes -replace '\s+', ' '
        $classes = $classes.Trim()
        
        if ($classes) {
            return "<h2$pre" + 'class="' + $classes + '"' + "$post>"
        } else {
            return "<h2$pre$post>"
        }
    })
    
    if ($content -ne $newContent) {
        Set-Content -Path $file.FullName -Value $newContent -Encoding UTF8
        Write-Host "Updated $($file.Name)"
    }
}
