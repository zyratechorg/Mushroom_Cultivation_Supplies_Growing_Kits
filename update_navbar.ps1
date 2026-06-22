$htmlFiles = Get-ChildItem -Filter *.html

foreach ($file in $htmlFiles) {
    $content = Get-Content $file.FullName -Raw

    # 1. RTL toggle
    $content = $content -replace '<button id="rtl-toggle" aria-label="Toggle RTL"[^>]*>RTL</button>', '<button id="rtl-toggle" aria-label="Toggle RTL"><i class="fa-solid fa-right-left"></i></button>'

    # 2. Login button
    $content = $content -replace '<a href="login\.html" class="btn btn-outline"[^>]*>Login</a>', '<a href="login.html" class="btn btn-primary" style="padding: 8px 20px; font-size: 0.9rem;">Login</a>'

    # Normalize home-2.html custom style link
    $content = $content -replace '<a href="home-2\.html" class="nav-link" style="color: var\(--secondary-color\);">Home 2</a>', '<a href="home-2.html" class="nav-link">Home 2</a>'

    # Remove existing active classes just in case
    $content = $content -replace 'class="nav-link active"', 'class="nav-link"'

    # 3. Add active class to current page
    $filename = $file.Name
    $searchString = '<a href="' + $filename + '" class="nav-link">'
    $replaceString = '<a href="' + $filename + '" class="nav-link active">'
    $content = $content.Replace($searchString, $replaceString)

    Set-Content -Path $file.FullName -Value $content -Encoding UTF8
}

Write-Host "Updated HTML files successfully."
