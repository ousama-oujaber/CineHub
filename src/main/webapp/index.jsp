<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CinéHub - Film Catalog Management</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&display=swap');

        * {
            font-family: 'Inter', sans-serif;
        }

        body {
            overflow-x: hidden;
        }

        .gradient-bg {
            background: linear-gradient(135deg, #1e3c72 0%, #2a5298 50%, #7e22ce 100%);
            position: relative;
        }

        .gradient-bg::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-image: url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='none' fill-rule='evenodd'%3E%3Cg fill='%23ffffff' fill-opacity='0.05'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/g%3E%3C/svg%3E");
        }

        .glass-effect {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(255, 255, 255, 0.2);
            box-shadow: 0 8px 32px 0 rgba(31, 38, 135, 0.37);
        }

        .card-hover {
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        }

        .card-hover:hover {
            transform: translateY(-10px) scale(1.02);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
        }

        .animate-fade-in {
            animation: fadeIn 0.8s ease-in-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(20px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .film-reel {
            background-image: repeating-linear-gradient(
                    90deg,
                    #667eea 0px,
                    #667eea 10px,
                    transparent 10px,
                    transparent 20px
            );
            height: 4px;
        }

        .glow {
            box-shadow: 0 0 20px rgba(102, 126, 234, 0.6);
        }

        .text-gradient {
            background: linear-gradient(90deg, #fbbf24, #f59e0b, #ec4899);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .pulse-dot {
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% {
                box-shadow: 0 0 0 0 rgba(34, 197, 94, 0.7);
            }
            70% {
                box-shadow: 0 0 0 10px rgba(34, 197, 94, 0);
            }
            100% {
                box-shadow: 0 0 0 0 rgba(34, 197, 94, 0);
            }
        }

        .feature-icon {
            transition: all 0.3s ease;
        }

        .feature-card:hover .feature-icon {
            transform: scale(1.1) rotate(5deg);
        }

        .floating {
            animation: floating 3s ease-in-out infinite;
        }

        @keyframes floating {
            0% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
            100% { transform: translateY(0px); }
        }

        .shimmer {
            background: linear-gradient(90deg, rgba(255,255,255,0) 0%, rgba(255,255,255,0.2) 50%, rgba(255,255,255,0) 100%);
            background-size: 200% 100%;
            animation: shimmer 2s infinite;
        }

        @keyframes shimmer {
            0% { background-position: -200% 0; }
            100% { background-position: 200% 0; }
        }

        .tab-active {
            border-bottom: 3px solid #fbbf24;
        }

        .film-card {
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .film-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background: linear-gradient(to bottom, transparent 0%, rgba(0,0,0,0.7) 100%);
            z-index: 1;
        }

        .film-card:hover {
            transform: scale(1.05);
            z-index: 10;
        }

        .film-card img {
            transition: transform 0.5s ease;
        }

        .film-card:hover img {
            transform: scale(1.1);
        }

        .film-card-content {
            position: absolute;
            bottom: 0;
            left: 0;
            right: 0;
            padding: 1rem;
            z-index: 2;
            transform: translateY(10px);
            opacity: 0;
            transition: all 0.3s ease;
        }

        .film-card:hover .film-card-content {
            transform: translateY(0);
            opacity: 1;
        }

        .search-input {
            transition: all 0.3s ease;
        }

        .search-input:focus {
            box-shadow: 0 0 0 3px rgba(251, 191, 36, 0.3);
            transform: translateY(-2px);
        }

        .testimonial-card {
            transition: all 0.3s ease;
        }

        .testimonial-card:hover {
            transform: translateY(-5px);
        }

        .dark-mode {
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 50%, #334155 100%);
        }

        .dark-mode .glass-effect {
            background: rgba(15, 23, 42, 0.7);
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        .notification-badge {
            animation: bounce 2s infinite;
        }

        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% {transform: translateY(0);}
            40% {transform: translateY(-10px);}
            60% {transform: translateY(-5px);}
        }

        .scroll-indicator {
            animation: scroll 2s infinite;
        }

        @keyframes scroll {
            0% { transform: translateY(0); opacity: 0; }
            50% { opacity: 1; }
            100% { transform: translateY(10px); opacity: 0; }
        }

        .api-method {
            font-family: 'Courier New', monospace;
            letter-spacing: 1px;
        }

        .code-block {
            background: rgba(0, 0, 0, 0.3);
            border-radius: 8px;
            padding: 1rem;
            font-family: 'Courier New', monospace;
            font-size: 0.875rem;
            overflow-x: auto;
        }

        .progress-bar {
            height: 6px;
            background: rgba(255, 255, 255, 0.2);
            border-radius: 3px;
            overflow: hidden;
        }

        .progress-fill {
            height: 100%;
            background: linear-gradient(90deg, #fbbf24, #f59e0b);
            border-radius: 3px;
            animation: progressAnimation 2s ease-in-out;
        }

        @keyframes progressAnimation {
            0% { width: 0; }
        }
    </style>
</head>
<body class="gradient-bg min-h-screen text-white transition-all duration-500">
<!-- Header -->
<nav class="glass-effect animate-fade-in relative z-50 sticky top-0">
    <div class="container mx-auto px-6 py-4">
        <div class="flex items-center justify-between">
            <div class="flex items-center space-x-3">
                <div class="relative">
                    <div class="absolute inset-0 bg-yellow-400 rounded-full blur-xl opacity-50"></div>
                    <div class="relative bg-gradient-to-br from-yellow-400 to-orange-500 p-2 rounded-xl">
                        <i class="fas fa-film text-white text-2xl"></i>
                    </div>
                </div>
                <span class="text-3xl font-bold text-white">CinéHub</span>
            </div>
            <div class="flex items-center space-x-6">
                <div class="hidden md:flex items-center space-x-6">
                    <a href="#features" class="hover:text-yellow-300 transition-colors">Features</a>
                    <a href="#showcase" class="hover:text-yellow-300 transition-colors">Showcase</a>
                    <a href="#testimonials" class="hover:text-yellow-300 transition-colors">Testimonials</a>
                    <a href="#api" class="hover:text-yellow-300 transition-colors">API</a>
                </div>
                <div class="flex items-center space-x-2 text-sm text-white bg-white bg-opacity-20 px-4 py-2 rounded-full">
                    <i class="fas fa-clock"></i>
                    <span><%= new java.text.SimpleDateFormat("MMM dd, yyyy HH:mm:ss").format(new java.util.Date()) %></span>
                </div>
                <button id="darkModeToggle" class="p-2 rounded-full bg-white bg-opacity-20 hover:bg-opacity-30 transition-all">
                    <i class="fas fa-moon"></i>
                </button>
                <div class="relative">
                    <button class="p-2 rounded-full bg-white bg-opacity-20 hover:bg-opacity-30 transition-all">
                        <i class="fas fa-bell"></i>
                    </button>
                    <div class="absolute top-0 right-0 w-3 h-3 bg-red-500 rounded-full notification-badge"></div>
                </div>
                <button id="mobileMenuToggle" class="md:hidden text-white">
                    <i class="fas fa-bars text-xl"></i>
                </button>
            </div>
        </div>
    </div>
</nav>

<!-- Mobile Menu -->
<div id="mobileMenu" class="fixed inset-0 bg-black bg-opacity-90 z-40 hidden">
    <div class="flex flex-col items-center justify-center h-full space-y-8">
        <a href="#features" class="text-2xl hover:text-yellow-300 transition-colors">Features</a>
        <a href="#showcase" class="text-2xl hover:text-yellow-300 transition-colors">Showcase</a>
        <a href="#testimonials" class="text-2xl hover:text-yellow-300 transition-colors">Testimonials</a>
        <a href="#api" class="text-2xl hover:text-yellow-300 transition-colors">API</a>
        <button id="closeMobileMenu" class="mt-8 p-2 rounded-full bg-white bg-opacity-20 hover:bg-opacity-30 transition-all">
            <i class="fas fa-times text-xl"></i>
        </button>
    </div>
</div>

<!-- Film Reel Divider -->
<div class="film-reel"></div>

<!-- Hero Section -->
<div class="container mx-auto px-6 py-16 animate-fade-in relative">
    <div class="absolute top-0 right-0 w-64 h-64 bg-purple-500 rounded-full filter blur-3xl opacity-20 floating"></div>
    <div class="absolute bottom-0 left-0 w-96 h-96 bg-blue-500 rounded-full filter blur-3xl opacity-20 floating" style="animation-delay: 1s;"></div>

    <div class="text-center mb-16 relative z-10">
        <h1 class="text-6xl md:text-7xl font-extrabold text-white mb-4 leading-tight">
            Film Catalog Management
            <span class="block text-gradient mt-2">
                Reimagined
            </span>
        </h1>
        <p class="text-xl text-white text-opacity-90 max-w-2xl mx-auto mb-8">
            Centralize and digitalize your entire cinema collection with enterprise-grade reliability and modern design
        </p>
        <div class="flex flex-col sm:flex-row items-center justify-center gap-4 mb-8">
            <div class="inline-flex items-center space-x-2 glass-effect px-6 py-3 rounded-full text-white">
                <div class="w-3 h-3 bg-green-400 rounded-full pulse-dot"></div>
                <span class="font-semibold">System Online</span>
            </div>
            <button class="bg-gradient-to-r from-yellow-400 to-orange-500 hover:from-yellow-500 hover:to-orange-600 text-white font-bold py-3 px-8 rounded-full transition-all transform hover:scale-105 shadow-lg">
                <i class="fas fa-rocket mr-2"></i> Get Started
            </button>
        </div>

        <!-- Search Bar -->
        <div class="max-w-2xl mx-auto mb-8">
            <div class="relative">
                <input type="text" placeholder="Search for films, directors, or categories..." class="search-input w-full py-4 px-6 pr-12 rounded-full bg-white bg-opacity-20 backdrop-blur-md border border-white border-opacity-30 focus:outline-none focus:bg-opacity-30 text-white placeholder-white placeholder-opacity-70">
                <button class="absolute right-2 top-1/2 transform -translate-y-1/2 bg-gradient-to-r from-yellow-400 to-orange-500 hover:from-yellow-500 hover:to-orange-600 text-white p-3 rounded-full transition-all">
                    <i class="fas fa-search"></i>
                </button>
            </div>
        </div>

        <!-- Scroll Indicator -->
        <div class="scroll-indicator">
            <i class="fas fa-chevron-down text-2xl text-white text-opacity-70"></i>
        </div>
    </div>

    <!-- API Endpoints Cards -->
    <div class="grid md:grid-cols-3 gap-8 mb-16 relative z-10">
        <!-- Films Card -->
        <a href="api/films" class="block card-hover glass-effect rounded-2xl p-8 border border-white border-opacity-20 text-white group">
            <div class="flex items-center justify-between mb-6">
                <div class="bg-gradient-to-br from-purple-500 to-indigo-600 p-4 rounded-xl group-hover:shadow-lg transition-all">
                    <i class="fas fa-film text-white text-2xl"></i>
                </div>
                <span class="text-sm font-semibold bg-purple-500 bg-opacity-30 px-3 py-1 rounded-full api-method">GET</span>
            </div>
            <h3 class="text-2xl font-bold mb-2">Films</h3>
            <p class="text-white text-opacity-70 mb-4">Browse the complete collection of films with ratings, synopses, and metadata</p>
            <div class="code-block mb-4">
                <span class="text-green-400">GET</span> /api/films
            </div>
            <div class="flex items-center justify-between">
                <span class="text-purple-300 font-semibold">/api/films</span>
                <i class="fas fa-arrow-right text-purple-300 group-hover:translate-x-2 transition-transform"></i>
            </div>
        </a>

        <!-- Directors Card -->
        <a href="api/directors" class="block card-hover glass-effect rounded-2xl p-8 border border-white border-opacity-20 text-white group">
            <div class="flex items-center justify-between mb-6">
                <div class="bg-gradient-to-br from-pink-500 to-rose-600 p-4 rounded-xl group-hover:shadow-lg transition-all">
                    <i class="fas fa-user-tie text-white text-2xl"></i>
                </div>
                <span class="text-sm font-semibold bg-pink-500 bg-opacity-30 px-3 py-1 rounded-full api-method">GET</span>
            </div>
            <h3 class="text-2xl font-bold mb-2">Directors</h3>
            <p class="text-white text-opacity-70 mb-4">Explore director profiles, biographies, and complete filmographies</p>
            <div class="code-block mb-4">
                <span class="text-green-400">GET</span> /api/directors
            </div>
            <div class="flex items-center justify-between">
                <span class="text-pink-300 font-semibold">/api/directors</span>
                <i class="fas fa-arrow-right text-pink-300 group-hover:translate-x-2 transition-transform"></i>
            </div>
        </a>

        <!-- Categories Card -->
        <a href="api/categories" class="block card-hover glass-effect rounded-2xl p-8 border border-white border-opacity-20 text-white group">
            <div class="flex items-center justify-between mb-6">
                <div class="bg-gradient-to-br from-yellow-500 to-orange-600 p-4 rounded-xl group-hover:shadow-lg transition-all">
                    <i class="fas fa-tags text-white text-2xl"></i>
                </div>
                <span class="text-sm font-semibold bg-yellow-500 bg-opacity-30 px-3 py-1 rounded-full api-method">GET</span>
            </div>
            <h3 class="text-2xl font-bold mb-2">Categories</h3>
            <p class="text-white text-opacity-70 mb-4">Discover films organized by genre, theme, and classification</p>
            <div class="code-block mb-4">
                <span class="text-green-400">GET</span> /api/categories
            </div>
            <div class="flex items-center justify-between">
                <span class="text-yellow-300 font-semibold">/api/categories</span>
                <i class="fas fa-arrow-right text-yellow-300 group-hover:translate-x-2 transition-transform"></i>
            </div>
        </a>
    </div>

    <!-- Stats Section -->
    <div class="grid grid-cols-2 md:grid-cols-4 gap-6 mb-16">
        <div class="glass-effect rounded-xl p-6 text-center">
            <div id="filmsCount" class="text-3xl font-bold mb-2">
                <i class="fas fa-spinner fa-spin text-2xl"></i>
            </div>
            <div class="text-white text-opacity-70">Films</div>
            <div class="progress-bar mt-3">
                <div id="filmsProgress" class="progress-fill" style="width: 0%;"></div>
            </div>
        </div>
        <div class="glass-effect rounded-xl p-6 text-center">
            <div id="directorsCount" class="text-3xl font-bold mb-2">
                <i class="fas fa-spinner fa-spin text-2xl"></i>
            </div>
            <div class="text-white text-opacity-70">Directors</div>
            <div class="progress-bar mt-3">
                <div id="directorsProgress" class="progress-fill" style="width: 0%;"></div>
            </div>
        </div>
        <div class="glass-effect rounded-xl p-6 text-center">
            <div id="categoriesCount" class="text-3xl font-bold mb-2">
                <i class="fas fa-spinner fa-spin text-2xl"></i>
            </div>
            <div class="text-white text-opacity-70">Categories</div>
            <div class="progress-bar mt-3">
                <div id="categoriesProgress" class="progress-fill" style="width: 0%;"></div>
            </div>
        </div>
        <div class="glass-effect rounded-xl p-6 text-center">
            <div id="uptimeCount" class="text-3xl font-bold mb-2">
                <i class="fas fa-spinner fa-spin text-2xl"></i>
            </div>
            <div class="text-white text-opacity-70">Uptime</div>
            <div class="progress-bar mt-3">
                <div id="uptimeProgress" class="progress-fill" style="width: 0%;"></div>
            </div>
        </div>
    </div>

    <!-- Film Showcase Section -->
    <section id="showcase" class="mb-16">
        <h2 class="text-4xl font-bold text-center mb-12">Featured Films</h2>
        <div class="grid grid-cols-2 md:grid-cols-4 gap-6">
            <div class="film-card rounded-xl overflow-hidden h-64">
                <img src="https://picsum.photos/seed/film1/300/450.jpg" alt="Film" class="w-full h-full object-cover">
                <div class="film-card-content">
                    <h3 class="text-xl font-bold mb-1">The Grand Adventure</h3>
                    <div class="flex items-center space-x-2 mb-2">
                        <div class="flex text-yellow-400">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star-half-alt"></i>
                        </div>
                        <span class="text-sm">4.5</span>
                    </div>
                    <p class="text-sm text-white text-opacity-80">Adventure, Drama</p>
                </div>
            </div>
            <div class="film-card rounded-xl overflow-hidden h-64">
                <img src="https://picsum.photos/seed/film2/300/450.jpg" alt="Film" class="w-full h-full object-cover">
                <div class="film-card-content">
                    <h3 class="text-xl font-bold mb-1">Mystery at Midnight</h3>
                    <div class="flex items-center space-x-2 mb-2">
                        <div class="flex text-yellow-400">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="far fa-star"></i>
                        </div>
                        <span class="text-sm">4.0</span>
                    </div>
                    <p class="text-sm text-white text-opacity-80">Mystery, Thriller</p>
                </div>
            </div>
            <div class="film-card rounded-xl overflow-hidden h-64">
                <img src="https://picsum.photos/seed/film3/300/450.jpg" alt="Film" class="w-full h-full object-cover">
                <div class="film-card-content">
                    <h3 class="text-xl font-bold mb-1">Love in Paris</h3>
                    <div class="flex items-center space-x-2 mb-2">
                        <div class="flex text-yellow-400">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                        </div>
                        <span class="text-sm">5.0</span>
                    </div>
                    <p class="text-sm text-white text-opacity-80">Romance, Drama</p>
                </div>
            </div>
            <div class="film-card rounded-xl overflow-hidden h-64">
                <img src="https://picsum.photos/seed/film4/300/450.jpg" alt="Film" class="w-full h-full object-cover">
                <div class="film-card-content">
                    <h3 class="text-xl font-bold mb-1">Space Odyssey</h3>
                    <div class="flex items-center space-x-2 mb-2">
                        <div class="flex text-yellow-400">
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star"></i>
                            <i class="fas fa-star-half-alt"></i>
                        </div>
                        <span class="text-sm">4.7</span>
                    </div>
                    <p class="text-sm text-white text-opacity-80">Sci-Fi, Adventure</p>
                </div>
            </div>
        </div>
        <div class="text-center mt-8">
            <button class="bg-gradient-to-r from-purple-500 to-indigo-600 hover:from-purple-600 hover:to-indigo-700 text-white font-bold py-3 px-8 rounded-full transition-all transform hover:scale-105 shadow-lg">
                View All Films <i class="fas fa-arrow-right ml-2"></i>
            </button>
        </div>
    </section>

    <!-- Testimonials Section -->
    <section id="testimonials" class="mb-16">
        <h2 class="text-4xl font-bold text-center mb-12">What Our Users Say</h2>
        <div class="grid md:grid-cols-3 gap-8">
            <div class="testimonial-card glass-effect rounded-2xl p-8 border border-white border-opacity-20">
                <div class="flex items-center mb-4">
                    <img src="https://picsum.photos/seed/user1/100/100.jpg" alt="User" class="w-12 h-12 rounded-full mr-4">
                    <div>
                        <h4 class="font-bold">Sarah Johnson</h4>
                        <p class="text-sm text-white text-opacity-70">Cinema Manager</p>
                    </div>
                </div>
                <div class="flex text-yellow-400 mb-4">
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                </div>
                <p class="text-white text-opacity-80">"CinéHub has completely transformed how we manage our film catalog. The intuitive interface and powerful features have saved us countless hours."</p>
            </div>
            <div class="testimonial-card glass-effect rounded-2xl p-8 border border-white border-opacity-20">
                <div class="flex items-center mb-4">
                    <img src="https://picsum.photos/seed/user2/100/100.jpg" alt="User" class="w-12 h-12 rounded-full mr-4">
                    <div>
                        <h4 class="font-bold">Michael Chen</h4>
                        <p class="text-sm text-white text-opacity-70">Film Director</p>
                    </div>
                </div>
                <div class="flex text-yellow-400 mb-4">
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                </div>
                <p class="text-white text-opacity-80">"As a director, I appreciate how easy it is to update my filmography and connect with my audience through CinéHub."</p>
            </div>
            <div class="testimonial-card glass-effect rounded-2xl p-8 border border-white border-opacity-20">
                <div class="flex items-center mb-4">
                    <img src="https://picsum.photos/seed/user3/100/100.jpg" alt="User" class="w-12 h-12 rounded-full mr-4">
                    <div>
                        <h4 class="font-bold">Emily Rodriguez</h4>
                        <p class="text-sm text-white text-opacity-70">Film Enthusiast</p>
                    </div>
                </div>
                <div class="flex text-yellow-400 mb-4">
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star"></i>
                    <i class="fas fa-star-half-alt"></i>
                </div>
                <p class="text-white text-opacity-80">"I love discovering new films through CinéHub. The recommendation engine is spot-on and has introduced me to so many hidden gems."</p>
            </div>
        </div>
    </section>

    <!-- Features Section with Tabs -->
    <section id="features" class="glass-effect rounded-3xl p-8 md:p-12 text-white relative z-10 mb-16">
        <h2 class="text-4xl font-bold mb-8 text-center">
            Built with Enterprise Standards
        </h2>

        <!-- Tabs -->
        <div class="flex flex-wrap justify-center mb-8 border-b border-white border-opacity-20">
            <button class="px-6 py-3 font-semibold tab-active transition-all" data-tab="architecture">
                Architecture
            </button>
            <button class="px-6 py-3 font-semibold hover:text-yellow-300 transition-all" data-tab="performance">
                Performance
            </button>
            <button class="px-6 py-3 font-semibold hover:text-yellow-300 transition-all" data-tab="security">
                Security
            </button>
            <button class="px-6 py-3 font-semibold hover:text-yellow-300 transition-all" data-tab="integration">
                Integration
            </button>
        </div>

        <!-- Tab Content -->
        <div id="architecture" class="tab-content">
            <div class="grid md:grid-cols-4 gap-6">
                <div class="feature-card text-center">
                    <div class="feature-icon bg-gradient-to-br from-blue-400 to-blue-600 w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-layer-group text-white text-2xl"></i>
                    </div>
                    <h4 class="font-bold text-lg mb-2">Spring Core</h4>
                    <p class="text-white text-opacity-70 text-sm">IoC & Dependency Injection</p>
                </div>
                <div class="feature-card text-center">
                    <div class="feature-icon bg-gradient-to-br from-green-400 to-green-600 w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-sitemap text-white text-2xl"></i>
                    </div>
                    <h4 class="font-bold text-lg mb-2">MVC Architecture</h4>
                    <p class="text-white text-opacity-70 text-sm">Multi-layered Design</p>
                </div>
                <div class="feature-card text-center">
                    <div class="feature-icon bg-gradient-to-br from-red-400 to-red-600 w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-database text-white text-2xl"></i>
                    </div>
                    <h4 class="font-bold text-lg mb-2">JPA & Hibernate</h4>
                    <p class="text-white text-opacity-70 text-sm">Robust Data Persistence</p>
                </div>
                <div class="feature-card text-center">
                    <div class="feature-icon bg-gradient-to-br from-purple-400 to-purple-600 w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-plug text-white text-2xl"></i>
                    </div>
                    <h4 class="font-bold text-lg mb-2">RESTful API</h4>
                    <p class="text-white text-opacity-70 text-sm">Modern JSON Interface</p>
                </div>
            </div>
        </div>

        <div id="performance" class="tab-content hidden">
            <div class="grid md:grid-cols-4 gap-6">
                <div class="feature-card text-center">
                    <div class="feature-icon bg-gradient-to-br from-indigo-400 to-indigo-600 w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-tachometer-alt text-white text-2xl"></i>
                    </div>
                    <h4 class="font-bold text-lg mb-2">Lightning Fast</h4>
                    <p class="text-white text-opacity-70 text-sm">Sub-second response times</p>
                </div>
                <div class="feature-card text-center">
                    <div class="feature-icon bg-gradient-to-br from-cyan-400 to-cyan-600 w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-memory text-white text-2xl"></i>
                    </div>
                    <h4 class="font-bold text-lg mb-2">Optimized Caching</h4>
                    <p class="text-white text-opacity-70 text-sm">Intelligent data management</p>
                </div>
                <div class="feature-card text-center">
                    <div class="feature-icon bg-gradient-to-br from-teal-400 to-teal-600 w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-expand-arrows-alt text-white text-2xl"></i>
                    </div>
                    <h4 class="font-bold text-lg mb-2">Scalable</h4>
                    <p class="text-white text-opacity-70 text-sm">Handles growing demands</p>
                </div>
                <div class="feature-card text-center">
                    <div class="feature-icon bg-gradient-to-br from-emerald-400 to-emerald-600 w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-chart-line text-white text-2xl"></i>
                    </div>
                    <h4 class="font-bold text-lg mb-2">Performance Analytics</h4>
                    <p class="text-white text-opacity-70 text-sm">Real-time monitoring</p>
                </div>
            </div>
        </div>

        <div id="security" class="tab-content hidden">
            <div class="grid md:grid-cols-4 gap-6">
                <div class="feature-card text-center">
                    <div class="feature-icon bg-gradient-to-br from-amber-400 to-amber-600 w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-shield-alt text-white text-2xl"></i>
                    </div>
                    <h4 class="font-bold text-lg mb-2">Secure Authentication</h4>
                    <p class="text-white text-opacity-70 text-sm">Multi-factor protection</p>
                </div>
                <div class="feature-card text-center">
                    <div class="feature-icon bg-gradient-to-br from-lime-400 to-lime-600 w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-lock text-white text-2xl"></i>
                    </div>
                    <h4 class="font-bold text-lg mb-2">Data Encryption</h4>
                    <p class="text-white text-opacity-70 text-sm">End-to-end security</p>
                </div>
                <div class="feature-card text-center">
                    <div class="feature-icon bg-gradient-to-br from-rose-400 to-rose-600 w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-user-shield text-white text-2xl"></i>
                    </div>
                    <h4 class="font-bold text-lg mb-2">Role-Based Access</h4>
                    <p class="text-white text-opacity-70 text-sm">Granular permissions</p>
                </div>
                <div class="feature-card text-center">
                    <div class="feature-icon bg-gradient-to-br from-violet-400 to-violet-600 w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-history text-white text-2xl"></i>
                    </div>
                    <h4 class="font-bold text-lg mb-2">Audit Trail</h4>
                    <p class="text-white text-opacity-70 text-sm">Complete activity logs</p>
                </div>
            </div>
        </div>

        <div id="integration" class="tab-content hidden">
            <div class="grid md:grid-cols-4 gap-6">
                <div class="feature-card text-center">
                    <div class="feature-icon bg-gradient-to-br from-pink-400 to-pink-600 w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-link text-white text-2xl"></i>
                    </div>
                    <h4 class="font-bold text-lg mb-2">Third-party APIs</h4>
                    <p class="text-white text-opacity-70 text-sm">Seamless integrations</p>
                </div>
                <div class="feature-card text-center">
                    <div class="feature-icon bg-gradient-to-br from-orange-400 to-orange-600 w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-cloud text-white text-2xl"></i>
                    </div>
                    <h4 class="font-bold text-lg mb-2">Cloud Services</h4>
                    <p class="text-white text-opacity-70 text-sm">AWS, Azure, GCP support</p>
                </div>
                <div class="feature-card text-center">
                    <div class="feature-icon bg-gradient-to-br from-blue-400 to-blue-600 w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-code-branch text-white text-2xl"></i>
                    </div>
                    <h4 class="font-bold text-lg mb-2">Webhooks</h4>
                    <p class="text-white text-opacity-70 text-sm">Real-time event notifications</p>
                </div>
                <div class="feature-card text-center">
                    <div class="feature-icon bg-gradient-to-br from-green-400 to-green-600 w-16 h-16 rounded-2xl flex items-center justify-center mx-auto mb-4">
                        <i class="fas fa-puzzle-piece text-white text-2xl"></i>
                    </div>
                    <h4 class="font-bold text-lg mb-2">Plugin System</h4>
                    <p class="text-white text-opacity-70 text-sm">Extensible architecture</p>
                </div>
            </div>
        </div>
    </section>

    <!-- API Documentation Preview -->
    <section id="api" class="mb-16">
        <h2 class="text-4xl font-bold text-center mb-12">API Documentation</h2>
        <div class="glass-effect rounded-3xl p-8 md:p-12">
            <div class="mb-8">
                <h3 class="text-2xl font-bold mb-4">Authentication</h3>
                <p class="text-white text-opacity-80 mb-4">All API requests require authentication using an API key. Include your API key in the request header:</p>
                <div class="code-block">
                    <span class="text-blue-400">Authorization:</span> Bearer YOUR_API_KEY
                </div>
            </div>

            <div class="mb-8">
                <h3 class="text-2xl font-bold mb-4">Endpoints</h3>
                <div class="space-y-4">
                    <div class="border-l-4 border-green-400 pl-4">
                        <div class="flex items-center mb-2">
                            <span class="bg-green-500 text-white px-2 py-1 rounded text-sm mr-2">GET</span>
                            <code class="text-white">/api/films</code>
                        </div>
                        <p class="text-white text-opacity-80">Retrieve a list of all films in the catalog.</p>
                    </div>
                    <div class="border-l-4 border-blue-400 pl-4">
                        <div class="flex items-center mb-2">
                            <span class="bg-blue-500 text-white px-2 py-1 rounded text-sm mr-2">POST</span>
                            <code class="text-white">/api/films</code>
                        </div>
                        <p class="text-white text-opacity-80">Add a new film to the catalog.</p>
                    </div>
                    <div class="border-l-4 border-yellow-400 pl-4">
                        <div class="flex items-center mb-2">
                            <span class="bg-yellow-500 text-white px-2 py-1 rounded text-sm mr-2">PUT</span>
                            <code class="text-white">/api/films/{id}</code>
                        </div>
                        <p class="text-white text-opacity-80">Update an existing film in the catalog.</p>
                    </div>
                    <div class="border-l-4 border-red-400 pl-4">
                        <div class="flex items-center mb-2">
                            <span class="bg-red-500 text-white px-2 py-1 rounded text-sm mr-2">DELETE</span>
                            <code class="text-white">/api/films/{id}</code>
                        </div>
                        <p class="text-white text-opacity-80">Remove a film from the catalog.</p>
                    </div>
                </div>
            </div>

            <div class="text-center">
                <a href="api-docs.jsp" class="bg-gradient-to-r from-indigo-500 to-purple-600 hover:from-indigo-600 hover:to-purple-700 text-white font-bold py-3 px-8 rounded-full transition-all transform hover:scale-105 shadow-lg inline-block">
                    View Full Documentation <i class="fas fa-book ml-2"></i>
                </a>
            </div>
        </div>
    </section>
</div>

<!-- Footer -->
<footer class="glass-effect py-8 mt-16 relative z-10">
    <div class="container mx-auto px-6">
        <div class="flex flex-col md:flex-row items-center justify-between text-white text-opacity-80">
            <div class="mb-4 md:mb-0">
                <p class="font-semibold">CinéHub Enterprise © 2025</p>
                <p class="text-sm">Film Catalog Management System</p>
            </div>
            <div class="flex items-center space-x-6">
                <span class="text-sm">Built with Spring Framework</span>
                <div class="flex items-center space-x-2">
                    <div class="w-2 h-2 bg-green-400 rounded-full"></div>
                    <span class="text-sm font-semibold">v1.0.0</span>
                </div>
                <div class="flex space-x-4">
                    <a href="#" class="hover:text-yellow-300 transition-colors"><i class="fab fa-twitter"></i></a>
                    <a href="#" class="hover:text-yellow-300 transition-colors"><i class="fab fa-github"></i></a>
                    <a href="#" class="hover:text-yellow-300 transition-colors"><i class="fab fa-linkedin"></i></a>
                </div>
            </div>
        </div>
    </div>
</footer>

<script>
    // Fetch real statistics from API
    async function loadStatistics() {
        try {
            // Fetch films count
            const filmsResponse = await fetch('/cinehub/api/films');
            const films = await filmsResponse.json();
            const filmsCount = films.length;
            document.getElementById('filmsCount').textContent = filmsCount.toLocaleString();

            // Calculate progress percentage (assuming max 500 films for visual scale)
            const filmsProgress = Math.min((filmsCount / 500) * 100, 100);
            document.getElementById('filmsProgress').style.width = filmsProgress + '%';

            // Fetch directors count
            const directorsResponse = await fetch('/cinehub/api/directors');
            const directors = await directorsResponse.json();
            const directorsCount = directors.length;
            document.getElementById('directorsCount').textContent = directorsCount.toLocaleString();
            
            // Calculate progress percentage (assuming max 500 directors for visual scale)
            const directorsProgress = Math.min((directorsCount / 500) * 100, 100);
            document.getElementById('directorsProgress').style.width = directorsProgress + '%';

            // Fetch categories count
            const categoriesResponse = await fetch('/cinehub/api/categories');
            const categories = await categoriesResponse.json();
            const categoriesCount = categories.length;
            document.getElementById('categoriesCount').textContent = categoriesCount.toLocaleString();
            
            // Calculate progress percentage (assuming max 50 categories for visual scale)
            const categoriesProgress = Math.min((categoriesCount / 50) * 100, 100);
            document.getElementById('categoriesProgress').style.width = categoriesProgress + '%';

            // Calculate uptime (simulated - you can replace with actual uptime API)
            const uptime = 99.9;
            document.getElementById('uptimeCount').textContent = uptime + '%';
            document.getElementById('uptimeProgress').style.width = uptime + '%';

        } catch (error) {
            console.error('Error loading statistics:', error);
            // Display error message
            document.getElementById('filmsCount').textContent = 'Error';
            document.getElementById('directorsCount').textContent = 'Error';
            document.getElementById('categoriesCount').textContent = 'Error';
            document.getElementById('uptimeCount').textContent = 'Error';
        }
    }

    // Tab functionality
    document.addEventListener('DOMContentLoaded', function() {
        // Load statistics on page load
        loadStatistics();

        const tabs = document.querySelectorAll('[data-tab]');
        const tabContents = document.querySelectorAll('.tab-content');

        tabs.forEach(tab => {
            tab.addEventListener('click', function() {
                const tabId = this.getAttribute('data-tab');

                // Remove active class from all tabs
                tabs.forEach(t => t.classList.remove('tab-active'));

                // Add active class to clicked tab
                this.classList.add('tab-active');

                // Hide all tab contents
                tabContents.forEach(content => content.classList.add('hidden'));

                // Show selected tab content
                document.getElementById(tabId).classList.remove('hidden');
            });
        });

        // Mobile menu toggle
        const mobileMenuToggle = document.getElementById('mobileMenuToggle');
        const mobileMenu = document.getElementById('mobileMenu');
        const closeMobileMenu = document.getElementById('closeMobileMenu');

        mobileMenuToggle.addEventListener('click', function() {
            mobileMenu.classList.remove('hidden');
        });

        closeMobileMenu.addEventListener('click', function() {
            mobileMenu.classList.add('hidden');
        });

        // Dark mode toggle
        const darkModeToggle = document.getElementById('darkModeToggle');
        const body = document.body;

        darkModeToggle.addEventListener('click', function() {
            body.classList.toggle('dark-mode');
            const icon = this.querySelector('i');
            if (body.classList.contains('dark-mode')) {
                icon.classList.remove('fa-moon');
                icon.classList.add('fa-sun');
            } else {
                icon.classList.remove('fa-sun');
                icon.classList.add('fa-moon');
            }
        });

        // Smooth scrolling for anchor links
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                    // Close mobile menu if open
                    mobileMenu.classList.add('hidden');
                }
            });
        });

        // Animate progress bars when they come into view
        const progressBars = document.querySelectorAll('.progress-fill');
        const observerOptions = {
            threshold: 0.5,
            rootMargin: '0px'
        };

        const progressObserver = new IntersectionObserver((entries) => {
            entries.forEach(entry => {
                if (entry.isIntersecting) {
                    const width = entry.target.style.width;
                    entry.target.style.width = '0';
                    setTimeout(() => {
                        entry.target.style.width = width;
                    }, 100);
                    progressObserver.unobserve(entry.target);
                }
            });
        }, observerOptions);

        progressBars.forEach(bar => {
            progressObserver.observe(bar);
        });
    });
</script>
</body>
</html>