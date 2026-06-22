import os
import re

html_files = [f for f in os.listdir('.') if f.endswith('.html')]

for file in html_files:
    with open(file, 'r', encoding='utf-8') as f:
        content = f.read()
    
    # Change RTL toggle
    content = re.sub(
        r'<button id="rtl-toggle" aria-label="Toggle RTL"[^>]*>RTL</button>',
        r'<button id="rtl-toggle" aria-label="Toggle RTL"><i class="fa-solid fa-right-left"></i></button>',
        content
    )
    
    # Change Login button
    content = re.sub(
        r'<a href="login.html" class="btn btn-outline"[^>]*>Login</a>',
        r'<a href="login.html" class="btn btn-primary" style="padding: 8px 20px; font-size: 0.9rem;">Login</a>',
        content
    )
    
    # Update active nav-link
    # First, remove existing style="color: var(--secondary-color);" or class="nav-link active"
    # Actually, let's just do a clean replacement of all nav-links
    
    def navlink_replacer(match):
        href = match.group(1)
        classes = match.group(2)
        rest = match.group(3)
        text = match.group(4)
        
        # If the href matches the current file, add 'active' class
        # (Handle case where file is index.html but href is just index.html)
        if href == file:
            new_class = "nav-link active"
        else:
            new_class = "nav-link"
            
        return f'<a href="{href}" class="{new_class}">{text}</a>'

    content = re.sub(
        r'<a href="([^"]+)" class="([^"]*nav-link[^"]*)"[^>]*>([^<]+)</a>',
        navlink_replacer,
        content
    )
    
    with open(file, 'w', encoding='utf-8') as f:
        f.write(content)

print("Updated HTML files.")
