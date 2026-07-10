$subtitles = @{
    'Common Questions' = 'Find answers to the most frequently asked questions about our products and mushroom cultivation.'
    'Beginner Guides' = 'Start your mycological journey with these easy-to-follow guides for first-time growers.'
    'Advanced Techniques' = 'Take your yields to the next level with professional methods and sterile lab practices.'
    'Video Masterclasses' = 'Watch our expert mycologists demonstrate techniques step-by-step.'
    'Step-by-Step Instructions' = 'Follow these detailed instructions to ensure a bountiful and healthy harvest.'
    'Premium Master Cultures' = 'Expand your genetic library with our vigorous, commercial-grade strains.'
    'The Cultivation Journey' = 'From spore to harvest, understand the complete lifecycle of your mushrooms.'
    'High-Tech Environments' = 'Explore the advanced climate control systems that maximize our yields.'
    'Featured Growing Kits' = 'Our most popular, ready-to-fruit kits for reliable and impressive harvests.'
    'Why Grow Mushrooms\?' = 'Discover the health, environmental, and culinary benefits of home cultivation.'
    'The Cultivation Process' = 'A simple, proven workflow to get you from inoculation to harvest.'
    'Grower Success Stories' = 'See the amazing results our community is achieving with MycoCraft kits.'
    'Compare Features' = 'Find the perfect cultivation setup that matches your goals and experience level.'
    'Frequently Asked Questions' = 'Everything you need to know about our subscriptions, shipping, and guarantees.'
    'Shop by Category' = 'Browse our complete catalog of cultivation supplies, cultures, and equipment.'
    'Spawn & Cultures' = 'High-quality genetics and vigorous spawn to jumpstart your next grow.'
    'Cultivation Accessories' = 'Professional-grade tools and supplies to optimize your mushroom farm.'
}

$files = Get-ChildItem -Path '.' -Filter '*.html'

foreach ($file in $files) {
    $content = Get-Content -Path $file.FullName -Raw
    $changed = $false
    
    foreach ($key in $subtitles.Keys) {
        $subtitle = $subtitles[$key]
        $pattern = "(?i)(<h2[^>]*>\s*$key\s*<\/h2>)\s*(?!<p class=`"section-subtitle`")"
        $replacement = "`$1`n            <p class=`"section-subtitle`">$subtitle</p>"
        
        if ($content -match $pattern) {
            $content = $content -replace $pattern, $replacement
            $changed = $true
        }
    }
    
    if ($changed) {
        Set-Content -Path $file.FullName -Value $content -Encoding UTF8
        Write-Host "Updated $($file.Name)"
    }
}
