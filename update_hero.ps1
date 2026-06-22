$filesToUpdate = @(
    "about.html",
    "products.html",
    "growing-guides.html",
    "community.html",
    "pricing.html",
    "contact.html"
)

foreach ($file in $filesToUpdate) {
    if (Test-Path $file) {
        $content = Get-Content $file -Raw
        
        # Increase padding in .page-header
        $content = $content -replace 'padding:\s*150px\s+0\s+80px;', 'padding: 220px 0 150px;'
        
        # Remove breadcrumb paragraph
        $content = $content -replace '(?m)^\s*<p class="breadcrumb">.*?</p>\s*$', ''
        
        Set-Content -Path $file -Value $content -Encoding UTF8
        Write-Host "Updated $file"
    } else {
        Write-Host "File not found: $file"
    }
}
Write-Host "Done"
