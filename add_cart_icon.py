import os
import glob

html_files = glob.glob('*.html')
target = '<button id="rtl-toggle" aria-label="Toggle RTL"><i class="fa-solid fa-right-left"></i></button>'
replacement = '<button id="rtl-toggle" aria-label="Toggle RTL"><i class="fa-solid fa-right-left"></i></button>\n                <a href="cart.html" aria-label="Cart" style="color: var(--text-main); font-size: 1.2rem; display: flex; align-items: center;"><i class="fa-solid fa-cart-shopping"></i></a>'

for file in html_files:
    with open(file, 'r', encoding='utf-8') as f:
        content = f.read()
        
    if '<i class="fa-solid fa-cart-shopping"></i>' not in content:
        content = content.replace(target, replacement)
        with open(file, 'w', encoding='utf-8') as f:
            f.write(content)
