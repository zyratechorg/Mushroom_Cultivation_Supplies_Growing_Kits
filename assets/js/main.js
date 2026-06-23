document.addEventListener('DOMContentLoaded', () => {
    // Set Active Nav Link
    const currentLocation = window.location.pathname.split('/').pop() || 'index.html';
    const navLinks = document.querySelectorAll('.nav-link');
    navLinks.forEach(link => {
        const linkPath = link.getAttribute('href');
        if (linkPath === currentLocation || (currentLocation === '' && linkPath === 'index.html')) {
            link.classList.add('active');
        } else {
            link.classList.remove('active');
        }
    });

    // Mobile Menu Toggle
    const hamburger = document.querySelector('.hamburger');
    const navMenu = document.querySelector('.nav-menu');

    if (hamburger && navMenu) {
        hamburger.addEventListener('click', () => {
            hamburger.classList.toggle('active');
            navMenu.classList.toggle('active');
        });
    }

    // Sticky Navbar
    const navbar = document.querySelector('.navbar');
    window.addEventListener('scroll', () => {
        if (window.scrollY > 50) {
            navbar.classList.add('sticky');
        } else {
            navbar.classList.remove('sticky');
        }
    });

    // Dark Mode Toggle
    const darkModeBtn = document.getElementById('dark-mode-toggle');
    if (darkModeBtn) {
        // Check local storage or system preference
        if (localStorage.getItem('theme') === 'dark' || 
            (!localStorage.getItem('theme') && window.matchMedia('(prefers-color-scheme: dark)').matches)) {
            document.body.classList.add('dark-mode');
        }

        darkModeBtn.addEventListener('click', () => {
            document.body.classList.toggle('dark-mode');
            if (document.body.classList.contains('dark-mode')) {
                localStorage.setItem('theme', 'dark');
            } else {
                localStorage.setItem('theme', 'light');
            }
        });
    }

    // RTL Toggle
    const rtlBtn = document.getElementById('rtl-toggle');
    if (rtlBtn) {
        if (localStorage.getItem('dir') === 'rtl') {
            document.documentElement.setAttribute('dir', 'rtl');
        }

        rtlBtn.addEventListener('click', () => {
            const currentDir = document.documentElement.getAttribute('dir');
            if (currentDir === 'rtl') {
                document.documentElement.setAttribute('dir', 'ltr');
                localStorage.setItem('dir', 'ltr');
            } else {
                document.documentElement.setAttribute('dir', 'rtl');
                localStorage.setItem('dir', 'rtl');
            }
        });
    }

    // Scroll Reveal Animation
    const reveals = document.querySelectorAll('.reveal');
    const revealOnScroll = () => {
        const windowHeight = window.innerHeight;
        const elementVisible = 150;

        reveals.forEach((reveal) => {
            const elementTop = reveal.getBoundingClientRect().top;
            if (elementTop < windowHeight - elementVisible) {
                reveal.classList.add('active');
            }
        });
    };

    window.addEventListener('scroll', revealOnScroll);
    revealOnScroll(); // Trigger on load

    // --- Dynamic Product Details Logic ---

    // 1. Intercept clicks on product cards to pass data via URL parameters
    const productLinks = document.querySelectorAll('a[href^="product-details.html"]');
    productLinks.forEach(link => {
        link.addEventListener('click', function(e) {
            const card = this.closest('.card');
            if (!card) return;

            const img = card.querySelector('img');
            const title = card.querySelector('.card-title');
            const price = card.querySelector('h4');
            const desc = card.querySelector('.card-text');

            if (title && price) {
                e.preventDefault(); // Stop normal navigation
                const url = new URL(this.href, window.location.href);
                url.searchParams.set('title', title.innerText);
                url.searchParams.set('price', price.innerText);
                if (img) url.searchParams.set('img', img.getAttribute('src'));
                if (desc) url.searchParams.set('desc', desc.innerText);
                
                window.location.href = url.toString();
            }
        });
    });

    // 2. Populate product-details.html if we are on that page
    if (window.location.pathname.includes('product-details.html')) {
        const params = new URLSearchParams(window.location.search);
        const titleParam = params.get('title');
        const priceParam = params.get('price');
        const imgParam = params.get('img');
        const descParam = params.get('desc');

        if (titleParam) {
            const h1 = document.querySelector('.product-info h1');
            if (h1) h1.innerText = titleParam;
        }
        
        if (priceParam) {
            const priceEl = document.querySelector('.product-info .price');
            if (priceEl) priceEl.innerText = priceParam;
        }
        
        if (imgParam) {
            const galleryImg = document.querySelector('.product-gallery img');
            if (galleryImg) {
                galleryImg.src = imgParam;
                galleryImg.alt = titleParam || 'Product Image';
                // Ensure correct alignments for dynamic images
                galleryImg.style.width = '100%';
                galleryImg.style.maxHeight = '500px';
                galleryImg.style.objectFit = 'cover';
                galleryImg.style.borderRadius = '16px';
            }
        }
        
        if (descParam) {
            // Find the first paragraph in product-info that isn't the yield text
            const descEl = document.querySelector('.product-info p:not(.mb-3)');
            if (descEl) descEl.innerText = descParam;
        }
    }

    // Scroll to Top Button
    const scrollTopBtn = document.createElement('button');
    scrollTopBtn.innerHTML = '<i class="fa-solid fa-arrow-up"></i>';
    scrollTopBtn.className = 'scroll-top-btn';
    scrollTopBtn.setAttribute('aria-label', 'Scroll to top');
    document.body.appendChild(scrollTopBtn);

    window.addEventListener('scroll', () => {
        if (window.scrollY > 300) {
            scrollTopBtn.classList.add('show');
        } else {
            scrollTopBtn.classList.remove('show');
        }
    });

    scrollTopBtn.addEventListener('click', () => {
        window.scrollTo({
            top: 0,
            behavior: 'smooth'
        });
    });
});
