import os
from bs4 import BeautifulSoup

subtitles = {
    'Common Questions': 'Find answers to the most frequently asked questions about our products and mushroom cultivation.',
    'Beginner Guides': 'Start your mycological journey with these easy-to-follow guides for first-time growers.',
    'Advanced Techniques': 'Take your yields to the next level with professional methods and sterile lab practices.',
    'Video Masterclasses': 'Watch our expert mycologists demonstrate techniques step-by-step.',
    'Step-by-Step Instructions': 'Follow these detailed instructions to ensure a bountiful and healthy harvest.',
    'Premium Master Cultures': 'Expand your genetic library with our vigorous, commercial-grade strains.',
    'The Cultivation Journey': 'From spore to harvest, understand the complete lifecycle of your mushrooms.',
    'High-Tech Environments': 'Explore the advanced climate control systems that maximize our yields.',
    'Featured Growing Kits': 'Our most popular, ready-to-fruit kits for reliable and impressive harvests.',
    'Why Grow Mushrooms?': 'Discover the health, environmental, and culinary benefits of home cultivation.',
    'The Cultivation Process': 'A simple, proven workflow to get you from inoculation to harvest.',
    'Grower Success Stories': 'See the amazing results our community is achieving with MycoCraft kits.',
    'Compare Features': 'Find the perfect cultivation setup that matches your goals and experience level.',
    'Frequently Asked Questions': 'Everything you need to know about our subscriptions, shipping, and guarantees.',
    'Shop by Category': 'Browse our complete catalog of cultivation supplies, cultures, and equipment.',
    'Spawn & Cultures': 'High-quality genetics and vigorous spawn to jumpstart your next grow.',
    'Cultivation Accessories': 'Professional-grade tools and supplies to optimize your mushroom farm.'
}

# List of html files
files = [f for f in os.listdir('.') if f.endswith('.html')]

for file in files:
    with open(file, 'r', encoding='utf-8') as f:
        html = f.read()
    
    soup = BeautifulSoup(html, 'html.parser')
    changed = False
    
    for h2 in soup.find_all('h2'):
        text = h2.get_text(strip=True)
        if text in subtitles:
            # Check if next element is p
            next_node = h2.find_next_sibling()
            if next_node and next_node.name == 'p':
                # Already has a p, let's just make sure it has the class
                if 'section-subtitle' not in next_node.get('class', []):
                    classes = next_node.get('class', [])
                    classes.append('section-subtitle')
                    next_node['class'] = classes
                    changed = True
            else:
                # Add subtitle
                p = soup.new_tag('p')
                p['class'] = 'section-subtitle'
                p.string = subtitles[text]
                h2.insert_after(p)
                # insert a newline for formatting
                p.insert_before('\n            ')
                changed = True

    if changed:
        with open(file, 'w', encoding='utf-8') as f:
            f.write(str(soup))
        print(f'Updated {file}')

