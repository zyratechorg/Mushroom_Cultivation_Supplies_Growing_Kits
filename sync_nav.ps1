$standardControls = @"
            <div class="nav-controls">
                <button id="dark-mode-toggle" aria-label="Toggle Dark Mode"><i class="fa-solid fa-moon"></i></button>
                <button id="rtl-toggle" aria-label="Toggle RTL"><i class="fa-solid fa-right-left"></i></button>
                <a href="login.html" class="btn btn-primary" style="padding: 8px 20px; font-size: 0.9rem;">Login</a>
                <div class="hamburger">
                    <span></span>
                    <span></span>
                    <span></span>
                </div>
            </div>
"@

$htmlFiles = Get-ChildItem -Filter *.html

foreach ($file in $htmlFiles) {
    $content = Get-Content $file.FullName -Raw

    # Use regex to find <div class="nav-controls">...</div> including all contents
    # (?s) makes . match newlines
    $content = $content -replace '(?s)<div class="nav-controls">.*?</div>\s*</div>\s*</nav>', "$standardControls`n        </div>`n    </nav>"

    Set-Content -Path $file.FullName -Value $content -Encoding UTF8
}
Write-Host "Updated nav controls in all files."
