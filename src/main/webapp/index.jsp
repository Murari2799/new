<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, viewport-fit=cover">
    <title>LUMINA — Modern Luxe E‑Commerce</title>
    <!-- Google Fonts: Clean, elevated typography -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:opsz,wght@14..32,300;14..32,400;14..32,500;14..32,600;14..32,700;14..32,800&family=Space+Grotesk:wght@400;500;600;700&display=swap" rel="stylesheet">
    <!-- Font Awesome 6 (Free) -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0-beta3/css/all.min.css">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background: #fefaf5;
            font-family: 'Inter', sans-serif;
            color: #161616;
            overflow-x: hidden;
            scroll-behavior: smooth;
        }

        /* glassmorphism + modern gradient touches */
        :root {
            --radiant-glow: radial-gradient(circle at 20% 30%, rgba(255, 215, 180, 0.3), transparent 70%);
            --deep-mocha: #2b241f;
            --warm-gold: #d4a373;
            --soft-blush: #fae1dd;
            --elegant-dark: #1e1b18;
            --card-white: rgba(255, 255, 255, 0.92);
            --shadow-soft: 0 20px 35px -12px rgba(0, 0, 0, 0.08), 0 1px 2px rgba(0, 0, 0, 0.02);
            --shadow-lifted: 0 25px 40px -12px rgba(0, 0, 0, 0.15);
            --border-glow: 1px solid rgba(212, 163, 115, 0.2);
        }

        .container {
            max-width: 1280px;
            margin: 0 auto;
            padding: 0 28px;
        }

        /* header — modern minimalist with blur */
        header {
            position: sticky;
            top: 0;
            z-index: 100;
            background: rgba(254, 250, 245, 0.9);
            backdrop-filter: blur(14px);
            border-bottom: 1px solid rgba(0, 0, 0, 0.04);
            transition: all 0.2s ease;
        }

        .header-inner {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 24px;
            padding: 18px 0;
        }

        .brand {
            font-family: 'Space Grotesk', monospace;
            font-weight: 700;
            font-size: 26px;
            letter-spacing: -0.02em;
            background: linear-gradient(135deg, #2b241f 0%, #b97f44 100%);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
        }

        .brand i {
            background: none;
            -webkit-background-clip: unset;
            color: #d4a373;
            font-size: 26px;
            margin-right: 5px;
        }

        nav.main-nav ul {
            display: flex;
            list-style: none;
            gap: 28px;
        }

        nav.main-nav a {
            text-decoration: none;
            font-weight: 500;
            color: #2c2c2c;
            transition: 0.2s;
            display: flex;
            align-items: center;
            gap: 6px;
            font-size: 15px;
        }

        nav.main-nav a i {
            font-size: 16px;
            color: #d4a373;
        }

        nav.main-nav a:hover {
            color: #b97f44;
        }

        .search {
            background: white;
            border-radius: 60px;
            padding: 8px 16px;
            display: flex;
            align-items: center;
            gap: 10px;
            border: 1px solid rgba(0, 0, 0, 0.06);
            box-shadow: 0 2px 6px rgba(0, 0, 0, 0.02);
            transition: all 0.2s;
        }

        .search input {
            border: none;
            background: transparent;
            outline: none;
            font-size: 14px;
            width: 200px;
            font-family: 'Inter', monospace;
        }

        .icon-btn {
            background: transparent;
            border: none;
            font-size: 20px;
            cursor: pointer;
            color: #2b241f;
            transition: color 0.2s;
        }

        .icon-btn:hover {
            color: #d4a373;
        }

        .cart {
            position: relative;
            display: inline-flex;
        }

        .cart-count {
            position: absolute;
            top: -8px;
            right: -10px;
            background: #d4a373;
            color: white;
            font-size: 11px;
            font-weight: 800;
            width: 20px;
            height: 20px;
            border-radius: 30px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .mobile-toggle {
            display: none;
            background: none;
            border: none;
            font-size: 24px;
            cursor: pointer;
        }

        /* modern hero with overlay + dynamic pattern */
        .hero {
            background: linear-gradient(115deg, #f3e7df 0%, #fcf4ed 100%);
            border-radius: 0 0 48px 48px;
            padding: 70px 0 90px;
            position: relative;
            overflow: hidden;
        }

        .hero::before {
            content: "";
            position: absolute;
            top: -30%;
            right: -20%;
            width: 500px;
            height: 500px;
            background: radial-gradient(circle, rgba(212, 163, 115, 0.2), transparent 70%);
            border-radius: 50%;
            pointer-events: none;
        }

        .hero-content {
            max-width: 600px;
            position: relative;
            z-index: 2;
        }

        .hero h1 {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 56px;
            font-weight: 700;
            line-height: 1.2;
            letter-spacing: -0.02em;
            background: linear-gradient(to right, #2b241f, #a26d3a);
            background-clip: text;
            -webkit-background-clip: text;
            color: transparent;
        }

        .hero p {
            font-size: 18px;
            color: #4a3b30;
            margin: 20px 0 32px;
            line-height: 1.4;
        }

        .btn-group {
            display: flex;
            gap: 16px;
            flex-wrap: wrap;
        }

        .btn {
            padding: 12px 28px;
            border-radius: 40px;
            font-weight: 600;
            font-size: 15px;
            cursor: pointer;
            transition: 0.25s ease;
            border: none;
            font-family: inherit;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-primary {
            background: #2b241f;
            color: white;
            box-shadow: 0 8px 18px rgba(0, 0, 0, 0.05);
        }

        .btn-primary:hover {
            background: #d4a373;
            color: #1e1b18;
            transform: translateY(-2px);
        }

        .btn-outline {
            background: transparent;
            border: 1.5px solid #2b241f;
            color: #2b241f;
        }

        .btn-outline:hover {
            background: #2b241f;
            color: white;
            transform: translateY(-2px);
        }

        /* section styles */
        .section {
            padding: 72px 0;
        }

        .section-title {
            font-family: 'Space Grotesk', sans-serif;
            font-size: 36px;
            font-weight: 600;
            text-align: center;
            margin-bottom: 14px;
        }

        .section-sub {
            text-align: center;
            color: #6b5a4b;
            margin-bottom: 48px;
            font-size: 17px;
        }

        /* categories grid : modern cards */
        .grid-categories {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(160px, 1fr));
            gap: 28px;
        }

        .cat-card-modern {
            background: var(--card-white);
            backdrop-filter: blur(2px);
            border-radius: 32px;
            padding: 28px 16px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s cubic-bezier(0.2, 0.9, 0.4, 1.1);
            border: var(--border-glow);
            box-shadow: var(--shadow-soft);
        }

        .cat-card-modern:hover {
            transform: translateY(-8px);
            box-shadow: var(--shadow-lifted);
            background: white;
            border-color: rgba(212, 163, 115, 0.5);
        }

        .cat-icon {
            font-size: 42px;
            color: #d4a373;
            margin-bottom: 14px;
        }

        .cat-card-modern h4 {
            font-weight: 600;
            font-size: 18px;
        }

        /* product grid — elegant */
        .products-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(270px, 1fr));
            gap: 32px;
        }

        .product-card {
            background: white;
            border-radius: 32px;
            overflow: hidden;
            transition: all 0.4s ease;
            box-shadow: 0 12px 24px -10px rgba(0, 0, 0, 0.04);
            border: 1px solid #f0e4db;
        }

        .product-card:hover {
            transform: translateY(-6px);
            box-shadow: 0 24px 40px -14px rgba(0, 0, 0, 0.12);
        }

        .product-img {
            width: 100%;
            height: 240px;
            object-fit: cover;
            transition: transform 0.5s;
        }

        .product-card:hover .product-img {
            transform: scale(1.02);
        }

        .product-body {
            padding: 18px 18px 20px;
        }

        .product-title {
            font-weight: 700;
            font-size: 18px;
            margin-bottom: 8px;
        }

        .price-wrap {
            display: flex;
            align-items: baseline;
            gap: 12px;
            margin: 12px 0;
        }

        .current-price {
            font-weight: 800;
            font-size: 22px;
            color: #2b241f;
        }

        .old-price {
            text-decoration: line-through;
            color: #998978;
            font-size: 14px;
        }

        .rating {
            color: #d4a373;
            margin: 8px 0;
            font-size: 14px;
        }

        .product-actions {
            display: flex;
            gap: 12px;
            margin-top: 10px;
        }

        .add-cart {
            flex: 1;
            background: #f3ece6;
            border: none;
            border-radius: 48px;
            padding: 12px 0;
            font-weight: 600;
            cursor: pointer;
            transition: 0.2s;
        }

        .add-cart:hover {
            background: #2b241f;
            color: white;
        }

        .wishlist-icon {
            background: #faf4ef;
            border: none;
            width: 44px;
            border-radius: 50%;
            cursor: pointer;
            transition: 0.2s;
        }

        /* flash sale premium */
        .deal-premium {
            background: linear-gradient(125deg, #27221e, #1f1b17);
            border-radius: 48px;
            display: flex;
            flex-wrap: wrap;
            overflow: hidden;
            color: white;
        }

        .deal-img {
            flex: 1.2;
            min-width: 280px;
            object-fit: cover;
            height: 380px;
        }

        .deal-content {
            flex: 1;
            padding: 40px 44px;
        }

        .timer-modern {
            display: flex;
            gap: 20px;
            margin: 28px 0;
        }

        .time-segment {
            background: rgba(255, 255, 255, 0.12);
            backdrop-filter: blur(6px);
            border-radius: 28px;
            padding: 12px 0;
            text-align: center;
            width: 80px;
        }

        .time-number {
            font-size: 32px;
            font-weight: 800;
            font-family: monospace;
        }

        .deal-discount-badge {
            background: #e35f21;
            border-radius: 40px;
            padding: 4px 14px;
            font-size: 14px;
            font-weight: 700;
            display: inline-block;
        }

        /* testimonials */
        .testimonial-scroll {
            display: flex;
            gap: 28px;
            overflow-x: auto;
            padding-bottom: 16px;
            scrollbar-width: thin;
        }

        .testimonial-card {
            background: white;
            border-radius: 32px;
            min-width: 320px;
            padding: 28px;
            box-shadow: var(--shadow-soft);
            border: 1px solid #f0e1d6;
        }

        /* newsletter */
        .newsletter-modern {
            background: #f5ede6;
            border-radius: 48px;
            padding: 56px 32px;
            text-align: center;
        }

        .news-group {
            display: flex;
            justify-content: center;
            gap: 12px;
            flex-wrap: wrap;
            margin-top: 32px;
        }

        .news-group input {
            background: white;
            border: none;
            border-radius: 80px;
            padding: 14px 24px;
            width: 300px;
            font-size: 16px;
        }

        footer {
            background: #171411;
            color: #ccc6c0;
            border-radius: 32px 32px 0 0;
            padding: 48px 0 32px;
            margin-top: 72px;
        }

        @media (max-width: 860px) {
            nav.main-nav {
                display: none;
            }
            .mobile-toggle {
                display: block;
            }
            .hero h1 {
                font-size: 42px;
            }
            .grid-categories {
                grid-template-columns: repeat(2, 1fr);
            }
            .products-grid {
                grid-template-columns: repeat(2, 1fr);
            }
        }

        @media (max-width: 620px) {
            .products-grid {
                grid-template-columns: 1fr;
            }
            .deal-content {
                padding: 28px;
            }
            .timer-modern {
                gap: 12px;
            }
            .time-segment {
                width: 60px;
            }
        }
    </style>
</head>
<body>

<header>
    <div class="container header-inner">
        <div style="display: flex; align-items: center; gap: 20px;">
            <button class="mobile-toggle" id="mobileToggleBtn" aria-label="Menu"><i class="fas fa-bars"></i></button>
            <div class="brand"><i class="fas fa-gem"></i> LUMINA</div>
        </div>
        <nav class="main-nav" id="desktopNav">
            <ul>
                <li><a href="#"><i class="fas fa-compass"></i> Discover</a></li>
                <li><a href="#trending"><i class="fas fa-fire"></i> Trending</a></li>
                <li><a href="#deals"><i class="fas fa-bolt"></i> Flash Sale</a></li>
                <li><a href="#"><i class="fas fa-store"></i> Studio</a></li>
            </ul>
        </nav>
        <div style="display: flex; gap: 14px; align-items: center;">
            <div class="search">
                <i class="fas fa-search" style="color:#b97f44;"></i>
                <input type="text" id="searchField" placeholder="Search gems...">
            </div>
            <button class="icon-btn" id="searchTriggerBtn"><i class="fas fa-arrow-right"></i></button>
            <div class="cart">
                <button class="icon-btn" id="cartIconBtn"><i class="fas fa-bag-shopping"></i></button>
                <span class="cart-count" id="globalCartCount">0</span>
            </div>
        </div>
    </div>
    <!-- mobile menu -->
    <div id="mobileMenuPanel" style="display: none; background: #fff; padding: 18px 24px; border-top: 1px solid #eee;">
        <ul style="list-style: none; display: flex; flex-direction: column; gap: 16px;">
            <li><a href="#">Discover</a></li>
            <li><a href="#trending">Trending</a></li>
            <li><a href="#deals">Flash Sale</a></li>
            <li><a href="#">Studio</a></li>
        </ul>
    </div>
</header>

<main>
    <!-- Hero section reimagined -->
    <section class="hero">
        <div class="container hero-content">
            <h1>Where elegance meets <br>modern craft</h1>
            <p>Curated essentials — from tech to timeless style. Elevate your everyday with Lumina's signature collection.</p>
            <div class="btn-group">
                <button class="btn btn-primary" id="heroShopBtn"><i class="fas fa-sparkle"></i> Shop now</button>
                <button class="btn btn-outline" id="heroDealsBtn"><i class="fas fa-gift"></i> Today’s deals</button>
            </div>
        </div>
    </section>

    <!-- Categories premium -->
    <section class="container section">
        <h2 class="section-title">Explore universes</h2>
        <p class="section-sub">Handpicked categories for your lifestyle</p>
        <div class="grid-categories" id="dynamicCategories"></div>
    </section>

    <!-- Trending Products section -->
    <section id="trending" class="container section">
        <h2 class="section-title">Iconic picks</h2>
        <p class="section-sub">Most loved & trending now</p>
        <div class="products-grid" id="productGridContainer"></div>
    </section>

    <!-- Premium Deal -->
    <section id="deals" class="container section">
        <div class="deal-premium" id="dealSection">
            <img class="deal-img" src="https://images.unsplash.com/photo-1546868871-7041f2a55e12?auto=format&fit=crop&w=1000&q=80" alt="luxury watch">
            <div class="deal-content">
                <h2 style="font-size: 32px; font-family: 'Space Grotesk';">Limited Edition: Horizon M2</h2>
                <p style="opacity: 0.8; margin: 12px 0;">Next-gen power wrapped in aerospace aluminium.</p>
                <div class="timer-modern">
                    <div class="time-segment"><div class="time-number" id="dealDays">00</div><div>days</div></div>
                    <div class="time-segment"><div class="time-number" id="dealHours">00</div><div>hours</div></div>
                    <div class="time-segment"><div class="time-number" id="dealMinutes">00</div><div>mins</div></div>
                    <div class="time-segment"><div class="time-number" id="dealSeconds">00</div><div>secs</div></div>
                </div>
                <div><span class="deal-discount-badge">-23% exclusive</span></div>
                <div style="display: flex; align-items: baseline; gap: 14px; margin: 20px 0">
                    <span style="font-size: 38px; font-weight: 800;">$899</span>
                    <span style="text-decoration: line-through; opacity: 0.6;">$1,199</span>
                </div>
                <button class="btn btn-primary" id="flashDealBtn" style="background: #d4a373; color: #1e1b18;"><i class="fas fa-bolt"></i> Claim deal</button>
            </div>
        </div>
    </section>

    <!-- Testimonials -->
    <section class="container section">
        <h2 class="section-title">Voices of Lumina</h2>
        <div class="testimonial-scroll" id="testiContainer"></div>
    </section>

    <!-- Newsletter -->
    <section class="container section">
        <div class="newsletter-modern">
            <i class="fas fa-envelope-open-text" style="font-size: 42px; color: #d4a373; margin-bottom: 12px; display: inline-block;"></i>
            <h3 style="font-size: 28px;">Join the inner circle</h3>
            <p>Exclusive drops & early access — delivered to you</p>
            <div class="news-group">
                <input type="email" id="newsEmail" placeholder="your@email.com">
                <button class="btn btn-primary" id="subscribeNewsBtn" style="background:#2b241f;">Subscribe</button>
            </div>
            <div id="newsMsg" style="margin-top: 12px; font-size: 14px;"></div>
        </div>
    </section>
</main>

<footer>
    <div class="container" style="display: flex; justify-content: space-between; flex-wrap: wrap; gap: 32px;">
        <div><i class="fas fa-gem"></i> LUMINA — modern commerce</div>
        <div>© 2026 — Timeless design</div>
    </div>
</footer>

<script>
    // ---------- REFINED DATA ----------
    const categories = [
        { id: "wearables", name: "Smartwear", icon: "fas fa-clock" },
        { id: "audio", name: "Studio Audio", icon: "fas fa-headphones" },
        { id: "editorial", name: "Editorial", icon: "fas fa-camera" },
        { id: "living", name: "Living", icon: "fas fa-couch" },
        { id: "beauty", name: "Aura", icon: "fas fa-spa" },
        { id: "accessory", name: "Archives", icon: "fas fa-gem" }
    ];

    const products = [
        { id: 101, title: "Voyager Backpack", price: 129, oldPrice: 189, rating: 4.8, img: "https://images.unsplash.com/photo-1553062407-98eeb64c6a62?auto=format&fit=crop&w=600&q=80", category: "wearables" },
        { id: 102, title: "Aether Buds Pro", price: 199, oldPrice: 279, rating: 4.9, img: "https://images.unsplash.com/photo-1590658268037-6bf12165a8df?auto=format&fit=crop&w=600&q=80", category: "audio" },
        { id: 103, title: "35mm Film Camera", price: 549, oldPrice: 699, rating: 4.7, img: "https://images.unsplash.com/photo-1516035069371-29a1b244cc32?auto=format&fit=crop&w=600&q=80", category: "editorial" },
        { id: 104, title: "Marble Desk Set", price: 89, rating: 4.6, oldPrice: 119, img: "https://images.unsplash.com/photo-1524758631624-e2822e304c36?auto=format&fit=crop&w=600&q=80", category: "living" },
        { id: 105, title: "Silk Serum", price: 68, rating: 4.9, img: "https://images.unsplash.com/photo-1570172619644-dfd03ed5d881?auto=format&fit=crop&w=600&q=80", category: "beauty" },
        { id: 106, title: "Chrono Minimalist", price: 299, oldPrice: 450, rating: 4.8, img: "https://images.unsplash.com/photo-1523170335258-f5ed11844a49?auto=format&fit=crop&w=600&q=80", category: "accessory" }
    ];

    let cartItemCount = 0;

    // DOM elements
    const categoriesContainer = document.getElementById("dynamicCategories");
    const productContainer = document.getElementById("productGridContainer");
    const cartCountSpan = document.getElementById("globalCartCount");
    const searchInputDom = document.getElementById("searchField");
    const searchBtn = document.getElementById("searchTriggerBtn");

    function updateCartUI() {
        cartCountSpan.innerText = cartItemCount;
    }

    function addToCartHandler(productId) {
        const productFound = products.find(p => p.id === productId);
        if(productFound) {
            cartItemCount++;
            updateCartUI();
            // micro feedback
            alert(`✨ ${productFound.title} added to your bag`);
        }
    }

    function renderCategories() {
        categoriesContainer.innerHTML = "";
        categories.forEach(cat => {
            const card = document.createElement("div");
            card.className = "cat-card-modern";
            card.innerHTML = `<div class="cat-icon"><i class="${cat.icon}"></i></div><h4>${cat.name}</h4><div style="font-size:13px; margin-top:6px; color:#8e7a67;">explore</div>`;
            card.addEventListener("click", () => {
                searchInputDom.value = cat.name;
                filterProductsByQuery(cat.name);
                document.getElementById("trending").scrollIntoView({ behavior: "smooth" });
            });
            categoriesContainer.appendChild(card);
        });
    }

    function filterProductsByQuery(query) {
        const term = query.trim().toLowerCase();
        if (!term) {
            renderProducts(products);
            return;
        }
        const filtered = products.filter(p => p.title.toLowerCase().includes(term) || p.category.toLowerCase().includes(term));
        renderProducts(filtered);
    }

    function renderProducts(productList) {
        if (!productContainer) return;
        productContainer.innerHTML = "";
        if(productList.length === 0) {
            productContainer.innerHTML = "<div style='grid-column:1/-1; text-align:center;padding:48px'>✨ No matches — explore another category</div>";
            return;
        }
        productList.forEach(prod => {
            const card = document.createElement("div");
            card.className = "product-card";
            card.innerHTML = `
                <img class="product-img" src="${prod.img}" alt="${prod.title}" loading="lazy">
                <div class="product-body">
                    <div class="product-title">${prod.title}</div>
                    <div class="price-wrap">
                        <span class="current-price">$${prod.price}</span>
                        ${prod.oldPrice ? `<span class="old-price">$${prod.oldPrice}</span>` : ''}
                    </div>
                    <div class="rating">${"★".repeat(Math.floor(prod.rating))} ${prod.rating}</div>
                    <div class="product-actions">
                        <button class="add-cart" data-pid="${prod.id}"><i class="fas fa-shopping-bag"></i> Add</button>
                        <button class="wishlist-icon" data-wish="${prod.id}"><i class="far fa-heart"></i></button>
                    </div>
                </div>
            `;
            productContainer.appendChild(card);
        });
        document.querySelectorAll(".add-cart").forEach(btn => {
            btn.addEventListener("click", (e) => {
                const pid = parseInt(btn.getAttribute("data-pid"));
                addToCartHandler(pid);
            });
        });
        document.querySelectorAll(".wishlist-icon").forEach(btn => {
            btn.addEventListener("click", () => alert("❤️ Saved to wishlist (demo)"));
        });
    }

    // search handlers
    function searchProducts() {
        filterProductsByQuery(searchInputDom.value);
    }
    searchBtn.addEventListener("click", searchProducts);
    searchInputDom.addEventListener("keypress", (e) => { if(e.key === "Enter") searchProducts(); });

    // Countdown timer premium
    function initDealTimer() {
        const targetDate = new Date();
        targetDate.setDate(targetDate.getDate() + 1);
        targetDate.setHours(15, 0, 0, 0);
        function updateTimer() {
            const now = new Date();
            let diff = targetDate - now;
            if (diff < 0) diff = 0;
            const days = Math.floor(diff / (1000 * 60 * 60 * 24));
            const hrs = Math.floor((diff % (86400000)) / 3600000);
            const mins = Math.floor((diff % 3600000) / 60000);
            const secs = Math.floor((diff % 60000) / 1000);
            document.getElementById("dealDays").innerText = String(days).padStart(2,'0');
            document.getElementById("dealHours").innerText = String(hrs).padStart(2,'0');
            document.getElementById("dealMinutes").innerText = String(mins).padStart(2,'0');
            document.getElementById("dealSeconds").innerText = String(secs).padStart(2,'0');
        }
        updateTimer();
        setInterval(updateTimer, 1000);
    }

    // testimonials
    const testimonialsData = [
        { name: "Sabrina W.", text: "Lumina pieces feel like heirlooms. The shipping and care is unmatched.", rating: 5, avatar: "https://randomuser.me/api/portraits/women/68.jpg" },
        { name: "Marcus L.", text: "Premium aesthetics, smooth experience. My go-to for future purchases.", rating: 5, avatar: "https://randomuser.me/api/portraits/men/32.jpg" }
    ];
    function renderTestimonials() {
        const testiDiv = document.getElementById("testiContainer");
        if(!testiDiv) return;
        testiDiv.innerHTML = "";
        testimonialsData.forEach(t => {
            const card = document.createElement("div");
            card.className = "testimonial-card";
            card.innerHTML = `<div><i class="fas fa-star" style="color:#d4a373;"></i> ${"★".repeat(t.rating)}</div>
            <p style="margin: 14px 0;">“${t.text}”</p>
            <div style="display:flex; align-items:center; gap:12px;"><img src="${t.avatar}" style="width:40px; height:40px; border-radius:50%; object-fit:cover;"> <strong>${t.name}</strong></div>`;
            testiDiv.appendChild(card);
        });
    }

    // news subscription
    const subscribeBtn = document.getElementById("subscribeNewsBtn");
    const newsMsg = document.getElementById("newsMsg");
    subscribeBtn.addEventListener("click", () => {
        const email = document.getElementById("newsEmail").value.trim();
        if (!email || !email.includes("@")) {
            newsMsg.style.color = "#c25a3a";
            newsMsg.innerText = "Please enter a valid email address.";
            return;
        }
        newsMsg.style.color = "#2b6e3c";
        newsMsg.innerText = "You're in! ✨ Welcome to Lumina.";
        document.getElementById("newsEmail").value = "";
        setTimeout(() => newsMsg.innerText = "", 3000);
    });

    // mobile menu toggle
    const mobileToggleBtn = document.getElementById("mobileToggleBtn");
    const mobilePanel = document.getElementById("mobileMenuPanel");
    mobileToggleBtn.addEventListener("click", () => {
        if (mobilePanel.style.display === "none" || !mobilePanel.style.display) mobilePanel.style.display = "block";
        else mobilePanel.style.display = "none";
    });

    // hero & deal buttons
    document.getElementById("heroShopBtn")?.addEventListener("click", () => document.getElementById("trending").scrollIntoView({ behavior: "smooth" }));
    document.getElementById("heroDealsBtn")?.addEventListener("click", () => document.getElementById("deals").scrollIntoView({ behavior: "smooth" }));
    const flashBtn = document.getElementById("flashDealBtn");
    if(flashBtn) flashBtn.addEventListener("click", () => { cartItemCount++; updateCartUI(); alert("🔥 Flash deal added to cart!") });
    document.getElementById("cartIconBtn")?.addEventListener("click", () => alert(`Cart contains ${cartItemCount} item(s).`));

    // initial render
    function init() {
        renderCategories();
        renderProducts(products);
        updateCartUI();
        initDealTimer();
        renderTestimonials();
    }
    init();
</script>
</body>
</html>
