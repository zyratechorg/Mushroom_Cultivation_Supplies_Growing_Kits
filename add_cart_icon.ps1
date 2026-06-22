$htmlFiles = Get-ChildItem -Filter *.html
$target = '<button id="rtl-toggle" aria-label="Toggle RTL"><i class="fa-solid fa-right-left"></i></button>'
$replacement = '<button id="rtl-toggle" aria-label="Toggle RTL"><i class="fa-solid fa-right-left"></i></button>' + "
                " + '<a href="cart.html" aria-label="Cart" style="color: var(--text-main); font-size: 1.2rem; display: flex; align-items: center;"><i class="fa-solid fa-cart-shopping"></i></a>'

foreach ($file in $htmlFiles) {
    $content = Get-Content -Path $file.FullName -Raw
    if ($content -notmatch '<i class="fa-solid fa-cart-shopping"></i>') {
        $content = $content.Replace($target, $replacement)
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
    }
}
