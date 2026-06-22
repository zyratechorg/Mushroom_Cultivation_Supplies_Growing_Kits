$files = Get-ChildItem -Filter *.html
foreach ($f in $files) {
    $content = Get-Content $f.FullName -Raw
    $pattern = '(?s)<div class="nav-controls"></div>\s*</div>\s*<div class="hamburger"></div>'
    $replacement = @"
                <div class="nav-controls">
                    <button id="dark-mode-toggle" aria-label="Toggle Dark Mode"><i class="fa-solid fa-moon"></i></button>
                    <button id="rtl-toggle" aria-label="Toggle RTL"><i class="fa-solid fa-right-left"></i></button>
                    <a href="cart.html" aria-label="Cart" style="color: var(--text-main); font-size: 1.2rem; display: flex; align-items: center;"><i class="fa-solid fa-cart-shopping"></i></a>
                    <a href="login.html" class="btn btn-primary" style="padding: 8px 20px; font-size: 0.9rem;">Login</a>
                </div>
            </div>
            <div class="hamburger">
                <span></span>
                <span></span>
                <span></span>
            </div>
"@
    $content = [regex]::Replace($content, $pattern, $replacement)
    Set-Content -Path $f.FullName -Value $content -Encoding UTF8
    Write-Host "Updated $($f.Name)"
}
