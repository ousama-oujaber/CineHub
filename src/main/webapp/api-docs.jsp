<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>CinéHub API Documentation</title>
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/prism/1.29.0/themes/prism-tomorrow.min.css">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@300;400;500;600;700;800;900&family=Fira+Code:wght@400;500;600&display=swap');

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

        .code-font {
            font-family: 'Fira Code', monospace;
        }

        .endpoint-card {
            transition: all 0.3s ease;
            border-left: 4px solid transparent;
            position: relative;
            overflow: hidden;
        }

        .endpoint-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 0;
            height: 100%;
            background: linear-gradient(90deg, rgba(251, 191, 36, 0.1), transparent);
            transition: width 0.3s ease;
        }

        .endpoint-card:hover::before {
            width: 100%;
        }

        .endpoint-card:hover {
            transform: translateX(5px);
            border-left-color: #fbbf24;
        }

        .method-badge {
            font-family: 'Fira Code', monospace;
            font-weight: 600;
            font-size: 0.75rem;
            padding: 0.25rem 0.75rem;
            border-radius: 0.375rem;
            display: inline-block;
            min-width: 70px;
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .method-badge::after {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.2), transparent);
            transition: left 0.5s;
        }

        .method-badge:hover::after {
            left: 100%;
        }

        .method-get {
            background: linear-gradient(135deg, #10b981, #059669);
            color: white;
            box-shadow: 0 4px 6px rgba(16, 185, 129, 0.3);
        }

        .method-post {
            background: linear-gradient(135deg, #3b82f6, #2563eb);
            color: white;
            box-shadow: 0 4px 6px rgba(59, 130, 246, 0.3);
        }

        .method-put {
            background: linear-gradient(135deg, #f59e0b, #d97706);
            color: white;
            box-shadow: 0 4px 6px rgba(245, 158, 11, 0.3);
        }

        .method-delete {
            background: linear-gradient(135deg, #ef4444, #dc2626);
            color: white;
            box-shadow: 0 4px 6px rgba(239, 68, 68, 0.3);
        }

        .code-block {
            background: rgba(0, 0, 0, 0.5);
            border-radius: 8px;
            padding: 1rem;
            font-family: 'Fira Code', monospace;
            font-size: 0.875rem;
            overflow-x: auto;
            border: 1px solid rgba(255, 255, 255, 0.1);
            position: relative;
        }

        .section-nav {
            position: sticky;
            top: 80px;
            max-height: calc(100vh - 100px);
            overflow-y: auto;
        }

        .nav-link {
            transition: all 0.2s ease;
            position: relative;
            overflow: hidden;
        }

        .nav-link::before {
            content: '';
            position: absolute;
            top: 0;
            left: -100%;
            width: 100%;
            height: 100%;
            background: linear-gradient(90deg, transparent, rgba(255, 255, 255, 0.1), transparent);
            transition: left 0.5s;
        }

        .nav-link:hover::before {
            left: 100%;
        }

        .nav-link:hover {
            background: rgba(255, 255, 255, 0.1);
            padding-left: 1rem;
        }

        .nav-link.active {
            background: rgba(251, 191, 36, 0.2);
            border-left: 3px solid #fbbf24;
            padding-left: 1rem;
        }

        .collapse-content {
            max-height: 0;
            overflow: hidden;
            transition: max-height 0.3s ease;
        }

        .collapse-content.open {
            max-height: 2000px;
        }

        pre {
            margin: 0;
            white-space: pre-wrap;
            word-wrap: break-word;
        }

        .endpoint-section {
            scroll-margin-top: 100px;
        }

        .floating {
            animation: floating 3s ease-in-out infinite;
        }

        @keyframes floating {
            0% { transform: translateY(0px); }
            50% { transform: translateY(-10px); }
            100% { transform: translateY(0px); }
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

        .copy-button {
            position: absolute;
            top: 0.5rem;
            right: 0.5rem;
            background: rgba(255, 255, 255, 0.1);
            border: 1px solid rgba(255, 255, 255, 0.2);
            color: white;
            padding: 0.25rem 0.5rem;
            border-radius: 0.25rem;
            font-size: 0.75rem;
            cursor: pointer;
            transition: all 0.2s ease;
        }

        .copy-button:hover {
            background: rgba(255, 255, 255, 0.2);
        }

        .copy-button.copied {
            background: rgba(34, 197, 94, 0.5);
        }

        .status-indicator {
            width: 8px;
            height: 8px;
            border-radius: 50%;
            display: inline-block;
            margin-right: 0.5rem;
        }

        .status-success { background-color: #10b981; }
        .status-warning { background-color: #f59e0b; }
        .status-error { background-color: #ef4444; }

        .api-test-panel {
            background: rgba(0, 0, 0, 0.3);
            border-radius: 8px;
            padding: 1rem;
            margin-top: 1rem;
            border: 1px solid rgba(255, 255, 255, 0.1);
        }

        .tab-active {
            border-bottom: 3px solid #fbbf24;
        }

        .search-input {
            transition: all 0.3s ease;
        }

        .search-input:focus {
            box-shadow: 0 0 0 3px rgba(251, 191, 36, 0.3);
            transform: translateY(-2px);
        }

        .dark-mode {
            background: linear-gradient(135deg, #0f172a 0%, #1e293b 50%, #334155 100%);
        }

        .dark-mode .glass-effect {
            background: rgba(15, 23, 42, 0.7);
            border: 1px solid rgba(255, 255, 255, 0.1);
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

        .endpoint-badge {
            position: absolute;
            top: 0.5rem;
            right: 0.5rem;
            background: rgba(251, 191, 36, 0.2);
            color: #fbbf24;
            padding: 0.25rem 0.5rem;
            border-radius: 0.25rem;
            font-size: 0.75rem;
            font-weight: 600;
        }

        .workflow-step {
            position: relative;
            padding-left: 2.5rem;
        }

        .workflow-step::before {
            content: '';
            position: absolute;
            top: 1.5rem;
            left: 0.75rem;
            height: calc(100% + 1rem);
            width: 2px;
            background: rgba(255, 255, 255, 0.2);
        }

        .workflow-step:last-child::before {
            display: none;
        }

        .workflow-number {
            position: absolute;
            top: 0.5rem;
            left: 0;
            width: 1.5rem;
            height: 1.5rem;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
            font-size: 0.75rem;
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

        .endpoint-group {
            margin-bottom: 1.5rem;
        }

        .endpoint-group-title {
            font-size: 1.25rem;
            font-weight: 600;
            margin-bottom: 1rem;
            color: #fbbf24;
            display: flex;
            align-items: center;
        }

        .endpoint-group-title i {
            margin-right: 0.5rem;
        }

        .endpoint-list {
            display: grid;
            gap: 1rem;
        }

        .param-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 0.5rem;
        }

        .param-table th, .param-table td {
            padding: 0.5rem;
            text-align: left;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .param-table th {
            font-weight: 600;
            color: #fbbf24;
        }

        .param-required {
            color: #ef4444;
            font-weight: 600;
        }

        .param-optional {
            color: #10b981;
        }
    </style>
</head>
<body class="gradient-bg min-h-screen text-white transition-all duration-500">
<!-- Header -->
<nav class="glass-effect sticky top-0 z-50">
    <div class="container mx-auto px-6 py-4">
        <div class="flex items-center justify-between">
            <div class="flex items-center space-x-3">
                <a href="index.jsp" class="flex items-center space-x-3">
                    <div class="relative">
                        <div class="absolute inset-0 bg-yellow-400 rounded-full blur-xl opacity-50"></div>
                        <div class="relative bg-gradient-to-br from-yellow-400 to-orange-500 p-2 rounded-xl">
                            <i class="fas fa-film text-white text-2xl"></i>
                        </div>
                    </div>
                    <span class="text-3xl font-bold text-white">CinéHub API</span>
                </a>
            </div>
            <div class="flex items-center space-x-4">
                <div class="flex items-center space-x-2 text-sm text-white bg-white bg-opacity-20 px-4 py-2 rounded-full">
                    <div class="w-3 h-3 bg-green-400 rounded-full pulse-dot"></div>
                    <span class="font-semibold">API Online</span>
                </div>
                <span class="text-sm bg-white bg-opacity-20 px-4 py-2 rounded-full">v1.0.0</span>
                <button id="darkModeToggle" class="p-2 rounded-full bg-white bg-opacity-20 hover:bg-opacity-30 transition-all">
                    <i class="fas fa-moon"></i>
                </button>
                <a href="index.jsp" class="bg-gradient-to-r from-yellow-400 to-orange-500 hover:from-yellow-500 hover:to-orange-600 text-white font-bold py-2 px-6 rounded-full transition-all transform hover:scale-105">
                    <i class="fas fa-home mr-2"></i> Home
                </a>
            </div>
        </div>
    </div>
</nav>

<!-- Film Reel Divider -->
<div class="film-reel"></div>

<div class="container mx-auto px-6 py-8">
    <div class="grid grid-cols-1 lg:grid-cols-4 gap-8">

        <!-- Sidebar Navigation -->
        <div class="lg:col-span-1">
            <div class="section-nav glass-effect rounded-2xl p-6">
                <div class="mb-6">
                    <div class="relative">
                        <input type="text" id="endpointSearch" placeholder="Search endpoints..." class="search-input w-full py-2 px-4 pr-10 rounded-full bg-white bg-opacity-20 backdrop-blur-md border border-white border-opacity-30 focus:outline-none focus:bg-opacity-30 text-white placeholder-white placeholder-opacity-70">
                        <button class="absolute right-2 top-1/2 transform -translate-y-1/2 text-white text-opacity-70">
                            <i class="fas fa-search"></i>
                        </button>
                    </div>
                </div>
                <h3 class="text-xl font-bold mb-4">Sections</h3>
                <div class="space-y-2" id="navLinks">
                    <a href="#overview" class="nav-link block py-2 rounded text-white text-opacity-80 hover:text-opacity-100">
                        <i class="fas fa-info-circle mr-2"></i> Overview
                    </a>
                    <a href="#authentication" class="nav-link block py-2 rounded text-white text-opacity-80 hover:text-opacity-100">
                        <i class="fas fa-key mr-2"></i> Authentication
                    </a>
                    <a href="#base-url" class="nav-link block py-2 rounded text-white text-opacity-80 hover:text-opacity-100">
                        <i class="fas fa-link mr-2"></i> Base URL
                    </a>
                    <a href="#categories" class="nav-link block py-2 rounded text-white text-opacity-80 hover:text-opacity-100">
                        <i class="fas fa-tags mr-2"></i> Categories
                    </a>
                    <a href="#directors" class="nav-link block py-2 rounded text-white text-opacity-80 hover:text-opacity-100">
                        <i class="fas fa-user-tie mr-2"></i> Directors
                    </a>
                    <a href="#films" class="nav-link block py-2 rounded text-white text-opacity-80 hover:text-opacity-100">
                        <i class="fas fa-film mr-2"></i> Films
                    </a>
                    <a href="#test-workflow" class="nav-link block py-2 rounded text-white text-opacity-80 hover:text-opacity-100">
                        <i class="fas fa-flask mr-2"></i> Test Workflow
                    </a>
                </div>
            </div>
        </div>

        <!-- Main Content -->
        <div class="lg:col-span-3 space-y-8">

            <!-- Overview Section -->
            <section id="overview" class="endpoint-section glass-effect rounded-2xl p-8 relative">
                <div class="absolute top-0 right-0 w-64 h-64 bg-purple-500 rounded-full filter blur-3xl opacity-20 floating"></div>
                <div class="relative z-10">
                    <h2 class="text-4xl font-bold mb-4">CinéHub API Documentation</h2>
                    <p class="text-white text-opacity-80 text-lg mb-6">
                        Complete REST API collection for CinéHub film catalog management system. Includes endpoints for Films, Directors, and Categories with CRUD operations, search, and statistics.
                    </p>
                    <div class="grid md:grid-cols-3 gap-4 mb-6">
                        <div class="bg-white bg-opacity-10 rounded-lg p-4 text-center transform hover:scale-105 transition-all">
                            <div class="text-3xl font-bold text-green-400 mb-2">23</div>
                            <div class="text-sm text-white text-opacity-70">Film Endpoints</div>
                        </div>
                        <div class="bg-white bg-opacity-10 rounded-lg p-4 text-center transform hover:scale-105 transition-all">
                            <div class="text-3xl font-bold text-pink-400 mb-2">13</div>
                            <div class="text-sm text-white text-opacity-70">Director Endpoints</div>
                        </div>
                        <div class="bg-white bg-opacity-10 rounded-lg p-4 text-center transform hover:scale-105 transition-all">
                            <div class="text-3xl font-bold text-yellow-400 mb-2">10</div>
                            <div class="text-sm text-white text-opacity-70">Category Endpoints</div>
                        </div>
                    </div>

                    <!-- Tabs -->
                    <div class="flex flex-wrap justify-center mb-6 border-b border-white border-opacity-20">
                        <button class="px-6 py-3 font-semibold tab-active transition-all" data-tab="introduction">
                            Introduction
                        </button>
                        <button class="px-6 py-3 font-semibold hover:text-yellow-300 transition-all" data-tab="quickstart">
                            Quick Start
                        </button>
                        <button class="px-6 py-3 font-semibold hover:text-yellow-300 transition-all" data-tab="status">
                            API Status
                        </button>
                    </div>

                    <!-- Tab Content -->
                    <div id="introduction" class="tab-content">
                        <p class="text-white text-opacity-80 mb-4">
                            The CinéHub API provides programmatic access to the film catalog management system. It follows RESTful principles and uses JSON for data exchange.
                        </p>
                        <p class="text-white text-opacity-80 mb-4">
                            This documentation covers all available endpoints, request/response formats, authentication requirements, and provides examples to help you get started quickly.
                        </p>
                    </div>

                    <div id="quickstart" class="tab-content hidden">
                        <h3 class="text-xl font-bold mb-4">Quick Start Guide</h3>
                        <ol class="list-decimal list-inside space-y-2 text-white text-opacity-80">
                            <li>Get your API key from the developer portal</li>
                            <li>Include the API key in the Authorization header</li>
                            <li>Make requests to the base URL: <code class="bg-black bg-opacity-30 px-2 py-1 rounded">http://localhost:8080/cinehub/api</code></li>
                            <li>Parse the JSON response in your application</li>
                        </ol>
                    </div>

                    <div id="status" class="tab-content hidden">
                        <h3 class="text-xl font-bold mb-4">API Status</h3>
                        <div class="space-y-3">
                            <div class="flex items-center justify-between bg-white bg-opacity-10 rounded-lg p-3">
                                <div class="flex items-center">
                                    <div class="status-indicator status-success"></div>
                                    <span>API Service</span>
                                </div>
                                <span class="text-green-400">Operational</span>
                            </div>
                            <div class="flex items-center justify-between bg-white bg-opacity-10 rounded-lg p-3">
                                <div class="flex items-center">
                                    <div class="status-indicator status-success"></div>
                                    <span>Database</span>
                                </div>
                                <span class="text-green-400">Operational</span>
                            </div>
                            <div class="flex items-center justify-between bg-white bg-opacity-10 rounded-lg p-3">
                                <div class="flex items-center">
                                    <div class="status-indicator status-warning"></div>
                                    <span>Authentication Service</span>
                                </div>
                                <span class="text-yellow-400">Maintenance</span>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Authentication Section -->
            <section id="authentication" class="endpoint-section glass-effect rounded-2xl p-8">
                <h2 class="text-3xl font-bold mb-4"><i class="fas fa-key mr-2 text-yellow-400"></i> Authentication</h2>
                <p class="text-white text-opacity-80 mb-4">
                    Currently, the API endpoints are open for development purposes. In production, authentication will be required using API keys.
                </p>
                <div class="code-block relative">
                    <button class="copy-button" onclick="copyToClipboard(this, 'Authorization: Bearer YOUR_API_KEY')">
                        <i class="fas fa-copy mr-1"></i> Copy
                    </button>
                    <pre><span class="text-blue-400">Authorization:</span> <span class="text-green-400">Bearer YOUR_API_KEY</span></pre>
                </div>

                <div class="mt-6 p-4 bg-yellow-500 bg-opacity-20 rounded-lg border-l-4 border-yellow-400">
                    <div class="flex items-center">
                        <i class="fas fa-exclamation-triangle text-yellow-400 mr-3"></i>
                        <div>
                            <h4 class="font-semibold">Development Mode</h4>
                            <p class="text-sm text-white text-opacity-80">Authentication is currently disabled for development purposes. This will change in production.</p>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Base URL Section -->
            <section id="base-url" class="endpoint-section glass-effect rounded-2xl p-8">
                <h2 class="text-3xl font-bold mb-4"><i class="fas fa-link mr-2 text-yellow-400"></i> Base URL</h2>
                <div class="code-block relative">
                    <button class="copy-button" onclick="copyToClipboard(this, 'http://localhost:8080/cinehub/api')">
                        <i class="fas fa-copy mr-1"></i> Copy
                    </button>
                    <pre><span class="text-yellow-400">http://localhost:8080/cinehub/api</span></pre>
                </div>
                <p class="text-white text-opacity-70 text-sm mt-4">
                    All API requests should be made to endpoints relative to this base URL.
                </p>
            </section>

            <!-- Categories Section -->
            <section id="categories" class="endpoint-section glass-effect rounded-2xl p-8">
                <h2 class="text-3xl font-bold mb-6"><i class="fas fa-tags mr-2 text-yellow-400"></i> Categories API</h2>
                <p class="text-white text-opacity-80 mb-6">
                    Endpoints for managing film categories/genres with comprehensive search and filtering capabilities.
                </p>

                <!-- Basic Operations -->
                <div class="endpoint-group">
                    <h3 class="endpoint-group-title">
                        <i class="fas fa-cogs"></i> Basic Operations
                    </h3>
                    <div class="endpoint-list">
                        <!-- Get All Categories -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/categories</code>
                                </div>
                                <button onclick="toggleCollapse('categories-get-all')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Retrieve all categories in the system</p>
                            <div id="categories-get-all" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Example Request</h4>
                                    <div class="code-block relative mb-4">
                                        <button class="copy-button" onclick="copyToClipboard(this, 'GET {{baseUrl}}/categories')">
                                            <i class="fas fa-copy mr-1"></i> Copy
                                        </button>
                                        <pre>GET {{baseUrl}}/categories</pre>
                                    </div>
                                    <h4 class="font-semibold mb-2">Response</h4>
                                    <div class="code-block relative">
                                        <button class="copy-button" onclick="copyToClipboard(this, categoriesResponse)">
                                            <i class="fas fa-copy mr-1"></i> Copy
                                        </button>
                                        <pre id="categoriesResponse">[
  {
    "idCategory": 1,
    "name": "Action",
    "description": "Action movies with intense sequences and high energy"
  },
  {
    "idCategory": 2,
    "name": "Drama",
    "description": "Dramatic films focusing on character development"
  }
]</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Category By ID -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/categories/{id}</code>
                                </div>
                                <button onclick="toggleCollapse('categories-get-id')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Retrieve a specific category by its ID</p>
                            <div id="categories-get-id" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>id</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The unique identifier of the category</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/categories/1</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Create Category -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-post">POST</span>
                                    <code class="code-font text-white">/categories</code>
                                </div>
                                <button onclick="toggleCollapse('categories-post')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Create a new category</p>
                            <div id="categories-post" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Request Body</h4>
                                    <div class="code-block relative mb-4">
                                        <button class="copy-button" onclick="copyToClipboard(this, createCategoryRequest)">
                                            <i class="fas fa-copy mr-1"></i> Copy
                                        </button>
                                        <pre id="createCategoryRequest">{
  "name": "Action",
  "description": "Action movies with intense sequences and high energy"
}</pre>
                                    </div>
                                    <h4 class="font-semibold mb-2">Response</h4>
                                    <p class="text-sm text-white text-opacity-70 mb-3">Returns the created category with its assigned ID.</p>
                                </div>
                            </div>
                        </div>

                        <!-- Update Category -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-put">PUT</span>
                                    <code class="code-font text-white">/categories/{id}</code>
                                </div>
                                <button onclick="toggleCollapse('categories-put')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Update an existing category</p>
                            <div id="categories-put" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>id</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The unique identifier of the category to update</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Request Body</h4>
                                    <div class="code-block relative mb-4">
                                        <button class="copy-button" onclick="copyToClipboard(this, updateCategoryRequest)">
                                            <i class="fas fa-copy mr-1"></i> Copy
                                        </button>
                                        <pre id="updateCategoryRequest">{
  "name": "Action & Adventure",
  "description": "Action and adventure movies with thrilling sequences"
}</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Delete Category -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-delete">DELETE</span>
                                    <code class="code-font text-white">/categories/{id}</code>
                                </div>
                                <button onclick="toggleCollapse('categories-delete')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Delete a category (only if no films are associated)</p>
                            <div id="categories-delete" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>id</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The unique identifier of the category to delete</td>
                                        </tr>
                                    </table>
                                    <div class="mt-4 p-3 bg-red-500 bg-opacity-20 rounded-lg border-l-4 border-red-400">
                                        <div class="flex items-center">
                                            <i class="fas fa-exclamation-triangle text-red-400 mr-3"></i>
                                            <div>
                                                <h4 class="font-semibold">Deletion Restriction</h4>
                                                <p class="text-sm text-white text-opacity-80">Categories can only be deleted if no films are associated with them.</p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Search Operations -->
                <div class="endpoint-group">
                    <h3 class="endpoint-group-title">
                        <i class="fas fa-search"></i> Search Operations
                    </h3>
                    <div class="endpoint-list">
                        <!-- Search Categories -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/categories/search?term={query}</code>
                                </div>
                                <button onclick="toggleCollapse('categories-search')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Search categories by name</p>
                            <div id="categories-search" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Query Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>term</td>
                                            <td>String</td>
                                            <td class="param-required">Yes</td>
                                            <td>Search term to match against category names</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/categories/search?term=action</pre>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Filter Operations -->
                <div class="endpoint-group">
                    <h3 class="endpoint-group-title">
                        <i class="fas fa-filter"></i> Filter Operations
                    </h3>
                    <div class="endpoint-list">
                        <!-- Get Categories With Films -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center space-x-3">
                                <span class="method-badge method-get">GET</span>
                                <code class="code-font text-white">/categories/with-films</code>
                            </div>
                            <p class="text-white text-opacity-70">Get only categories that have associated films</p>
                        </div>

                        <!-- Get Empty Categories -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center space-x-3">
                                <span class="method-badge method-get">GET</span>
                                <code class="code-font text-white">/categories/empty</code>
                            </div>
                            <p class="text-white text-opacity-70">Get categories with no associated films</p>
                        </div>
                    </div>
                </div>

                <!-- Statistics Operations -->
                <div class="endpoint-group">
                    <h3 class="endpoint-group-title">
                        <i class="fas fa-chart-bar"></i> Statistics Operations
                    </h3>
                    <div class="endpoint-list">
                        <!-- Get Film Count in Category -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/categories/{id}/film-count</code>
                                </div>
                                <button onclick="toggleCollapse('categories-film-count')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get the count of films in a specific category</p>
                            <div id="categories-film-count" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>id</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The unique identifier of the category</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/categories/1/film-count</pre>
                                    </div>
                                    <h4 class="font-semibold mb-2 mt-4">Response</h4>
                                    <div class="code-block">
                                        <pre>{
  "categoryId": 1,
  "categoryName": "Action",
  "filmCount": 15
}</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Total Categories Count -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center space-x-3">
                                <span class="method-badge method-get">GET</span>
                                <code class="code-font text-white">/categories/count</code>
                            </div>
                            <p class="text-white text-opacity-70">Get total number of categories</p>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Directors Section -->
            <section id="directors" class="endpoint-section glass-effect rounded-2xl p-8">
                <h2 class="text-3xl font-bold mb-6"><i class="fas fa-user-tie mr-2 text-pink-400"></i> Directors API</h2>
                <p class="text-white text-opacity-80 mb-6">
                    Endpoints for managing film directors with comprehensive search and filtering capabilities.
                </p>

                <!-- Basic Operations -->
                <div class="endpoint-group">
                    <h3 class="endpoint-group-title">
                        <i class="fas fa-cogs"></i> Basic Operations
                    </h3>
                    <div class="endpoint-list">
                        <!-- Get All Directors -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/directors</code>
                                </div>
                                <button onclick="toggleCollapse('directors-get-all')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Retrieve all directors in the system</p>
                            <div id="directors-get-all" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Example Request</h4>
                                    <div class="code-block relative mb-4">
                                        <button class="copy-button" onclick="copyToClipboard(this, 'GET {{baseUrl}}/directors')">
                                            <i class="fas fa-copy mr-1"></i> Copy
                                        </button>
                                        <pre>GET {{baseUrl}}/directors</pre>
                                    </div>
                                    <h4 class="font-semibold mb-2">Response</h4>
                                    <div class="code-block relative">
                                        <button class="copy-button" onclick="copyToClipboard(this, directorsResponse)">
                                            <i class="fas fa-copy mr-1"></i> Copy
                                        </button>
                                        <pre id="directorsResponse">[
  {
    "idDirector": 1,
    "firstName": "Christopher",
    "lastName": "Nolan",
    "nationality": "British-American",
    "birthDate": "1970-07-30",
    "biography": "Christopher Nolan is a British-American film director, producer, and screenwriter known for his distinctive filmmaking style."
  },
  {
    "idDirector": 2,
    "firstName": "Steven",
    "lastName": "Spielberg",
    "nationality": "American",
    "birthDate": "1946-12-18",
    "biography": "Steven Spielberg is an American film director, producer, and screenwriter."
  }
]</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Director By ID -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/directors/{id}</code>
                                </div>
                                <button onclick="toggleCollapse('directors-get-id')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Retrieve a specific director by their ID</p>
                            <div id="directors-get-id" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>id</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The unique identifier of the director</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/directors/1</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Create Director -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-post">POST</span>
                                    <code class="code-font text-white">/directors</code>
                                </div>
                                <button onclick="toggleCollapse('directors-post')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Create a new director</p>
                            <div id="directors-post" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Request Body</h4>
                                    <div class="code-block relative mb-4">
                                        <button class="copy-button" onclick="copyToClipboard(this, createDirectorRequest)">
                                            <i class="fas fa-copy mr-1"></i> Copy
                                        </button>
                                        <pre id="createDirectorRequest">{
  "firstName": "Christopher",
  "lastName": "Nolan",
  "nationality": "British-American",
  "birthDate": "1970-07-30",
  "biography": "Christopher Nolan is a British-American film director, producer, and screenwriter known for his distinctive filmmaking style."
}</pre>
                                    </div>
                                    <h4 class="font-semibold mb-2">Response</h4>
                                    <p class="text-sm text-white text-opacity-70 mb-3">Returns the created director with its assigned ID.</p>
                                </div>
                            </div>
                        </div>

                        <!-- Update Director -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-put">PUT</span>
                                    <code class="code-font text-white">/directors/{id}</code>
                                </div>
                                <button onclick="toggleCollapse('directors-put')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Update an existing director</p>
                            <div id="directors-put" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>id</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The unique identifier of the director to update</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Request Body</h4>
                                    <div class="code-block relative mb-4">
                                        <button class="copy-button" onclick="copyToClipboard(this, updateDirectorRequest)">
                                            <i class="fas fa-copy mr-1"></i> Copy
                                        </button>
                                        <pre id="updateDirectorRequest">{
  "firstName": "Christopher",
  "lastName": "Nolan",
  "nationality": "British-American",
  "birthDate": "1970-07-30",
  "biography": "Christopher Nolan is an acclaimed British-American film director, producer, and screenwriter."
}</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Delete Director -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-delete">DELETE</span>
                                    <code class="code-font text-white">/directors/{id}</code>
                                </div>
                                <button onclick="toggleCollapse('directors-delete')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Delete a director (only if no films are associated)</p>
                            <div id="directors-delete" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>id</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The unique identifier of the director to delete</td>
                                        </tr>
                                    </table>
                                    <div class="mt-4 p-3 bg-red-500 bg-opacity-20 rounded-lg border-l-4 border-red-400">
                                        <div class="flex items-center">
                                            <i class="fas fa-exclamation-triangle text-red-400 mr-3"></i>
                                            <div>
                                                <h4 class="font-semibold">Deletion Restriction</h4>
                                                <p class="text-sm text-white text-opacity-80">Directors can only be deleted if no films are associated with them.</p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Search Operations -->
                <div class="endpoint-group">
                    <h3 class="endpoint-group-title">
                        <i class="fas fa-search"></i> Search Operations
                    </h3>
                    <div class="endpoint-list">
                        <!-- Search Directors -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/directors/search?term={query}</code>
                                </div>
                                <button onclick="toggleCollapse('directors-search')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Search directors by first or last name</p>
                            <div id="directors-search" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Query Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>term</td>
                                            <td>String</td>
                                            <td class="param-required">Yes</td>
                                            <td>Search term to match against director names</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/directors/search?term=nolan</pre>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Filter Operations -->
                <div class="endpoint-group">
                    <h3 class="endpoint-group-title">
                        <i class="fas fa-filter"></i> Filter Operations
                    </h3>
                    <div class="endpoint-list">
                        <!-- Get Directors By Nationality -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/directors/nationality/{nationality}</code>
                                </div>
                                <button onclick="toggleCollapse('directors-nationality')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get directors filtered by nationality</p>
                            <div id="directors-nationality" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>nationality</td>
                                            <td>String</td>
                                            <td class="param-required">Yes</td>
                                            <td>The nationality to filter directors by</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/directors/nationality/American</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Directors By Birth Date Range -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/directors/birth-date?start={start}&end={end}</code>
                                </div>
                                <button onclick="toggleCollapse('directors-birth-date')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get directors born within a date range</p>
                            <div id="directors-birth-date" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Query Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>start</td>
                                            <td>Date</td>
                                            <td class="param-required">Yes</td>
                                            <td>Start date of the range (YYYY-MM-DD format)</td>
                                        </tr>
                                        <tr>
                                            <td>end</td>
                                            <td>Date</td>
                                            <td class="param-required">Yes</td>
                                            <td>End date of the range (YYYY-MM-DD format)</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/directors/birth-date?start=1960-01-01&end=1980-12-31</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Directors With Films -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center space-x-3">
                                <span class="method-badge method-get">GET</span>
                                <code class="code-font text-white">/directors/with-films</code>
                            </div>
                            <p class="text-white text-opacity-70">Get only directors who have directed films</p>
                        </div>

                        <!-- Get Directors Without Films -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center space-x-3">
                                <span class="method-badge method-get">GET</span>
                                <code class="code-font text-white">/directors/without-films</code>
                            </div>
                            <p class="text-white text-opacity-70">Get directors with no films in the database</p>
                        </div>
                    </div>
                </div>

                <!-- Statistics Operations -->
                <div class="endpoint-group">
                    <h3 class="endpoint-group-title">
                        <i class="fas fa-chart-bar"></i> Statistics Operations
                    </h3>
                    <div class="endpoint-list">
                        <!-- Get Top Directors -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/directors/top</code>
                                </div>
                                <button onclick="toggleCollapse('directors-top')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get directors ordered by number of films directed</p>
                            <div id="directors-top" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Response</h4>
                                    <div class="code-block">
                                        <pre>[
  {
    "idDirector": 1,
    "firstName": "Christopher",
    "lastName": "Nolan",
    "filmCount": 12
  },
  {
    "idDirector": 2,
    "firstName": "Steven",
    "lastName": "Spielberg",
    "filmCount": 35
  }
]</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Film Count for Director -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/directors/{id}/film-count</code>
                                </div>
                                <button onclick="toggleCollapse('directors-film-count')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get the count of films directed by a specific director</p>
                            <div id="directors-film-count" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>id</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The unique identifier of the director</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/directors/1/film-count</pre>
                                    </div>
                                    <h4 class="font-semibold mb-2 mt-4">Response</h4>
                                    <div class="code-block">
                                        <pre>{
  "directorId": 1,
  "directorName": "Christopher Nolan",
  "filmCount": 12
}</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Total Directors Count -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center space-x-3">
                                <span class="method-badge method-get">GET</span>
                                <code class="code-font text-white">/directors/count</code>
                            </div>
                            <p class="text-white text-opacity-70">Get total number of directors</p>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Films Section -->
            <section id="films" class="endpoint-section glass-effect rounded-2xl p-8">
                <h2 class="text-3xl font-bold mb-6"><i class="fas fa-film mr-2 text-purple-400"></i> Films API</h2>
                <p class="text-white text-opacity-80 mb-6">
                    Endpoints for managing films with comprehensive search and filtering capabilities.
                </p>

                <!-- Basic Operations -->
                <div class="endpoint-group">
                    <h3 class="endpoint-group-title">
                        <i class="fas fa-cogs"></i> Basic Operations
                    </h3>
                    <div class="endpoint-list">
                        <!-- Get All Films -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <span class="endpoint-badge">Most Used</span>
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films</code>
                                </div>
                                <button onclick="toggleCollapse('films-get-all')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Retrieve all films in the system</p>
                            <div id="films-get-all" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Example Request</h4>
                                    <div class="code-block relative mb-4">
                                        <button class="copy-button" onclick="copyToClipboard(this, 'GET {{baseUrl}}/films')">
                                            <i class="fas fa-copy mr-1"></i> Copy
                                        </button>
                                        <pre>GET {{baseUrl}}/films</pre>
                                    </div>
                                    <h4 class="font-semibold mb-2">Response</h4>
                                    <div class="code-block relative">
                                        <button class="copy-button" onclick="copyToClipboard(this, filmsResponse)">
                                            <i class="fas fa-copy mr-1"></i> Copy
                                        </button>
                                        <pre id="filmsResponse">[
  {
    "idFilm": 1,
    "title": "Inception",
    "releaseYear": 2010,
    "duration": 148,
    "synopsis": "A thief who steals corporate secrets through the use of dream-sharing technology is given the inverse task of planting an idea into the mind of a C.E.O.",
    "rating": 8.8,
    "director": {
      "idDirector": 1,
      "firstName": "Christopher",
      "lastName": "Nolan"
    },
    "category": {
      "idCategory": 1,
      "name": "Sci-Fi"
    }
  }
]</pre>
                                    </div>

                                    <!-- API Test Panel -->
                                    <div class="api-test-panel">
                                        <h4 class="font-semibold mb-3">Test this Endpoint</h4>
                                        <div class="flex space-x-2 mb-3">
                                            <button onclick="testEndpoint('GET', '/films')" class="bg-green-500 hover:bg-green-600 text-white px-4 py-2 rounded transition-all">
                                                <i class="fas fa-play mr-2"></i> Send Request
                                            </button>
                                            <button onclick="clearResponse('films-get-all-response')" class="bg-gray-500 hover:bg-gray-600 text-white px-4 py-2 rounded transition-all">
                                                <i class="fas fa-trash mr-2"></i> Clear
                                            </button>
                                        </div>
                                        <div id="films-get-all-response" class="bg-black bg-opacity-30 rounded p-3 font-mono text-sm max-h-40 overflow-y-auto hidden">
                                            <!-- Response will be displayed here -->
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Film By ID -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/{id}</code>
                                </div>
                                <button onclick="toggleCollapse('films-get-id')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Retrieve a specific film by its ID</p>
                            <div id="films-get-id" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>id</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The unique identifier of the film</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/films/1</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Create Film -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-post">POST</span>
                                    <code class="code-font text-white">/films</code>
                                </div>
                                <button onclick="toggleCollapse('films-post')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Create a new film with director and category</p>
                            <div id="films-post" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Request Body</h4>
                                    <div class="code-block relative mb-4">
                                        <button class="copy-button" onclick="copyToClipboard(this, createFilmRequest)">
                                            <i class="fas fa-copy mr-1"></i> Copy
                                        </button>
                                        <pre id="createFilmRequest">{
  "film": {
    "title": "Inception",
    "releaseYear": 2010,
    "duration": 148,
    "synopsis": "A thief who steals corporate secrets through the use of dream-sharing technology is given the inverse task of planting an idea into the mind of a C.E.O.",
    "rating": 8.8
  },
  "directorId": 1,
  "categoryId": 1
}</pre>
                                    </div>
                                    <h4 class="font-semibold mb-2">Response</h4>
                                    <p class="text-sm text-white text-opacity-70 mb-3">Returns the created film with its assigned ID.</p>
                                </div>
                            </div>
                        </div>

                        <!-- Update Film -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-put">PUT</span>
                                    <code class="code-font text-white">/films/{id}</code>
                                </div>
                                <button onclick="toggleCollapse('films-put')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Update an existing film</p>
                            <div id="films-put" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>id</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The unique identifier of the film to update</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Request Body</h4>
                                    <div class="code-block relative mb-4">
                                        <button class="copy-button" onclick="copyToClipboard(this, updateFilmRequest)">
                                            <i class="fas fa-copy mr-1"></i> Copy
                                        </button>
                                        <pre id="updateFilmRequest">{
  "film": {
    "title": "Inception",
    "releaseYear": 2010,
    "duration": 148,
    "synopsis": "A mind-bending thriller about dream manipulation and corporate espionage.",
    "rating": 8.9
  },
  "directorId": 1,
  "categoryId": 1
}</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Delete Film -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-delete">DELETE</span>
                                    <code class="code-font text-white">/films/{id}</code>
                                </div>
                                <button onclick="toggleCollapse('films-delete')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Delete a film</p>
                            <div id="films-delete" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>id</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The unique identifier of the film to delete</td>
                                        </tr>
                                    </table>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Search Operations -->
                <div class="endpoint-group">
                    <h3 class="endpoint-group-title">
                        <i class="fas fa-search"></i> Search Operations
                    </h3>
                    <div class="endpoint-list">
                        <!-- Search Films -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/search?term={query}</code>
                                </div>
                                <button onclick="toggleCollapse('films-search')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Search films by title or synopsis</p>
                            <div id="films-search" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Query Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>term</td>
                                            <td>String</td>
                                            <td class="param-required">Yes</td>
                                            <td>Search term to match against film titles and synopses</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/films/search?term=inception</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Films By Title -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/title/{title}</code>
                                </div>
                                <button onclick="toggleCollapse('films-title')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get films by title (case insensitive, partial match)</p>
                            <div id="films-title" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>title</td>
                                            <td>String</td>
                                            <td class="param-required">Yes</td>
                                            <td>Title or partial title to search for</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/films/title/inception</pre>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Filter Operations -->
                <div class="endpoint-group">
                    <h3 class="endpoint-group-title">
                        <i class="fas fa-filter"></i> Filter Operations
                    </h3>
                    <div class="endpoint-list">
                        <!-- Get Films By Year -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/year/{year}</code>
                                </div>
                                <button onclick="toggleCollapse('films-year')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get films released in a specific year</p>
                            <div id="films-year" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>year</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The release year to filter by</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/films/year/2010</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Films By Year Range -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/year-range?start={start}&end={end}</code>
                                </div>
                                <button onclick="toggleCollapse('films-year-range')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get films released within a year range</p>
                            <div id="films-year-range" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Query Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>start</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>Start year of the range</td>
                                        </tr>
                                        <tr>
                                            <td>end</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>End year of the range</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/films/year-range?start=2010&end=2020</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Films By Director -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/director/{directorId}</code>
                                </div>
                                <button onclick="toggleCollapse('films-director')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get all films by a specific director</p>
                            <div id="films-director" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>directorId</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The unique identifier of the director</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/films/director/1</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Films By Category -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/category/{categoryId}</code>
                                </div>
                                <button onclick="toggleCollapse('films-category')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get all films in a specific category</p>
                            <div id="films-category" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>categoryId</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The unique identifier of the category</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/films/category/1</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Films By Category Name -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/category-name/{categoryName}</code>
                                </div>
                                <button onclick="toggleCollapse('films-category-name')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get films by category name</p>
                            <div id="films-category-name" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>categoryName</td>
                                            <td>String</td>
                                            <td class="param-required">Yes</td>
                                            <td>The name of the category</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/films/category-name/Action</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Films By Director And Category -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/director/{directorId}/category/{categoryId}</code>
                                </div>
                                <button onclick="toggleCollapse('films-director-category')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get films filtered by both director and category</p>
                            <div id="films-director-category" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>directorId</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The unique identifier of the director</td>
                                        </tr>
                                        <tr>
                                            <td>categoryId</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The unique identifier of the category</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/films/director/1/category/1</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Films By Minimum Rating -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/rating?min={min}</code>
                                </div>
                                <button onclick="toggleCollapse('films-rating-min')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get films with rating equal to or above minimum</p>
                            <div id="films-rating-min" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Query Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>min</td>
                                            <td>Decimal</td>
                                            <td class="param-required">Yes</td>
                                            <td>Minimum rating value</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/films/rating?min=8.0</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Films By Rating Range -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/rating?min={min}&max={max}</code>
                                </div>
                                <button onclick="toggleCollapse('films-rating-range')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get films within a rating range</p>
                            <div id="films-rating-range" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Query Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>min</td>
                                            <td>Decimal</td>
                                            <td class="param-required">Yes</td>
                                            <td>Minimum rating value</td>
                                        </tr>
                                        <tr>
                                            <td>max</td>
                                            <td>Decimal</td>
                                            <td class="param-required">Yes</td>
                                            <td>Maximum rating value</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/films/rating?min=7.0&max=9.0</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Top Rated Films -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/top-rated</code>
                                </div>
                                <button onclick="toggleCollapse('films-top-rated')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get films ordered by rating (highest first)</p>
                            <div id="films-top-rated" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Response</h4>
                                    <div class="code-block">
                                        <pre>[
  {
    "idFilm": 1,
    "title": "Inception",
    "rating": 8.8,
    "director": {
      "firstName": "Christopher",
      "lastName": "Nolan"
    }
  },
  {
    "idFilm": 2,
    "title": "The Dark Knight",
    "rating": 9.0,
    "director": {
      "firstName": "Christopher",
      "lastName": "Nolan"
    }
  }
]</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Recent Films -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/recent?year={year}</code>
                                </div>
                                <button onclick="toggleCollapse('films-recent')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get films released from a specific year onwards</p>
                            <div id="films-recent" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Query Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>year</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The year to start from</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/films/recent?year=2020</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Films Ordered By Year -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/by-year</code>
                                </div>
                                <button onclick="toggleCollapse('films-by-year')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get all films ordered by release year (oldest first)</p>
                            <div id="films-by-year" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Response</h4>
                                    <div class="code-block">
                                        <pre>[
  {
    "idFilm": 1,
    "title": "Classic Film",
    "releaseYear": 1950
  },
  {
    "idFilm": 2,
    "title": "Modern Film",
    "releaseYear": 2020
  }
]</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Unrated Films -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/unrated</code>
                                </div>
                                <button onclick="toggleCollapse('films-unrated')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get films that have no rating assigned</p>
                            <div id="films-unrated" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Response</h4>
                                    <div class="code-block">
                                        <pre>[
  {
    "idFilm": 1,
    "title": "Unrated Film",
    "releaseYear": 2020,
    "rating": null
  }
]</pre>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Statistics Operations -->
                <div class="endpoint-group">
                    <h3 class="endpoint-group-title">
                        <i class="fas fa-chart-bar"></i> Statistics Operations
                    </h3>
                    <div class="endpoint-list">
                        <!-- Get Average Rating (All Films) -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/average-rating</code>
                                </div>
                                <button onclick="toggleCollapse('films-average-rating')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get the average rating across all films</p>
                            <div id="films-average-rating" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Response</h4>
                                    <div class="code-block">
                                        <pre>{
  "averageRating": 7.8,
  "totalFilms": 150,
  "ratedFilms": 120
}</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Average Rating By Category -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/average-rating/category/{categoryId}</code>
                                </div>
                                <button onclick="toggleCollapse('films-average-rating-category')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get the average rating for films in a specific category</p>
                            <div id="films-average-rating-category" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Path Parameters</h4>
                                    <table class="param-table">
                                        <tr>
                                            <th>Parameter</th>
                                            <th>Type</th>
                                            <th>Required</th>
                                            <th>Description</th>
                                        </tr>
                                        <tr>
                                            <td>categoryId</td>
                                            <td>Integer</td>
                                            <td class="param-required">Yes</td>
                                            <td>The unique identifier of the category</td>
                                        </tr>
                                    </table>
                                    <h4 class="font-semibold mb-2 mt-4">Example Request</h4>
                                    <div class="code-block">
                                        <pre>GET {{baseUrl}}/films/average-rating/category/1</pre>
                                    </div>
                                    <h4 class="font-semibold mb-2 mt-4">Response</h4>
                                    <div class="code-block">
                                        <pre>{
  "categoryId": 1,
  "categoryName": "Action",
  "averageRating": 7.5,
  "totalFilms": 25,
  "ratedFilms": 20
}</pre>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Get Total Films Count -->
                        <div class="endpoint-card bg-white bg-opacity-5 rounded-lg p-6 mb-4 relative">
                            <div class="flex items-center justify-between mb-3">
                                <div class="flex items-center space-x-3">
                                    <span class="method-badge method-get">GET</span>
                                    <code class="code-font text-white">/films/count</code>
                                </div>
                                <button onclick="toggleCollapse('films-count')" class="text-yellow-400 hover:text-yellow-300">
                                    <i class="fas fa-chevron-down"></i>
                                </button>
                            </div>
                            <p class="text-white text-opacity-70 mb-3">Get total number of films in the database</p>
                            <div id="films-count" class="collapse-content">
                                <div class="border-t border-white border-opacity-20 pt-4 mt-4">
                                    <h4 class="font-semibold mb-2">Response</h4>
                                    <div class="code-block">
                                        <pre>{
  "totalFilms": 150
}</pre>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </section>

            <!-- Test Workflow Section -->
            <section id="test-workflow" class="endpoint-section glass-effect rounded-2xl p-8">
                <h2 class="text-3xl font-bold mb-6"><i class="fas fa-flask mr-2 text-green-400"></i> Test Workflow</h2>
                <p class="text-white text-opacity-80 mb-6">
                    A complete test workflow to create and verify data in the system.
                </p>

                <div class="space-y-4">
                    <div class="workflow-step bg-white bg-opacity-5 rounded-lg p-4">
                        <div class="workflow-number bg-blue-500 text-white">1</div>
                        <div class="font-semibold mb-2">Create Action Category</div>
                        <p class="text-sm text-white text-opacity-70">POST /categories</p>
                        <div class="mt-2">
                            <button onclick="testWorkflowStep(1)" class="bg-blue-500 hover:bg-blue-600 text-white px-3 py-1 rounded text-sm transition-all">
                                <i class="fas fa-play mr-1"></i> Test
                            </button>
                        </div>
                        <div id="workflow-step-1" class="mt-3 hidden">
                            <div class="code-block">
                                <pre>{
  "name": "Action",
  "description": "Action and adventure films"
}</pre>
                            </div>
                        </div>
                    </div>

                    <div class="workflow-step bg-white bg-opacity-5 rounded-lg p-4">
                        <div class="workflow-number bg-blue-500 text-white">2</div>
                        <div class="font-semibold mb-2">Create Director (Christopher Nolan)</div>
                        <p class="text-sm text-white text-opacity-70">POST /directors</p>
                        <div class="mt-2">
                            <button onclick="testWorkflowStep(2)" class="bg-blue-500 hover:bg-blue-600 text-white px-3 py-1 rounded text-sm transition-all">
                                <i class="fas fa-play mr-1"></i> Test
                            </button>
                        </div>
                        <div id="workflow-step-2" class="mt-3 hidden">
                            <div class="code-block">
                                <pre>{
  "firstName": "Christopher",
  "lastName": "Nolan",
  "nationality": "British-American",
  "birthDate": "1970-07-30",
  "biography": "Acclaimed filmmaker known for complex narratives"
}</pre>
                            </div>
                        </div>
                    </div>

                    <div class="workflow-step bg-white bg-opacity-5 rounded-lg p-4">
                        <div class="workflow-number bg-blue-500 text-white">3</div>
                        <div class="font-semibold mb-2">Create Film (Inception)</div>
                        <p class="text-sm text-white text-opacity-70">POST /films</p>
                        <div class="mt-2">
                            <button onclick="testWorkflowStep(3)" class="bg-blue-500 hover:bg-blue-600 text-white px-3 py-1 rounded text-sm transition-all">
                                <i class="fas fa-play mr-1"></i> Test
                            </button>
                        </div>
                        <div id="workflow-step-3" class="mt-3 hidden">
                            <div class="code-block">
                                <pre>{
  "film": {
    "title": "Inception",
    "releaseYear": 2010,
    "duration": 148,
    "synopsis": "A mind-bending thriller about dreams",
    "rating": 8.8
  },
  "directorId": "{{directorId}}",
  "categoryId": "{{categoryId}}"
}</pre>
                            </div>
                        </div>
                    </div>

                    <div class="workflow-step bg-white bg-opacity-5 rounded-lg p-4">
                        <div class="workflow-number bg-green-500 text-white">4</div>
                        <div class="font-semibold mb-2">Verify Film Created</div>
                        <p class="text-sm text-white text-opacity-70">GET /films/{filmId}</p>
                        <div class="mt-2">
                            <button onclick="testWorkflowStep(4)" class="bg-green-500 hover:bg-green-600 text-white px-3 py-1 rounded text-sm transition-all">
                                <i class="fas fa-play mr-1"></i> Test
                            </button>
                        </div>
                    </div>

                    <div class="workflow-step bg-white bg-opacity-5 rounded-lg p-4">
                        <div class="workflow-number bg-green-500 text-white">5</div>
                        <div class="font-semibold mb-2">Search for Film</div>
                        <p class="text-sm text-white text-opacity-70">GET /films/search?term=inception</p>
                        <div class="mt-2">
                            <button onclick="testWorkflowStep(5)" class="bg-green-500 hover:bg-green-600 text-white px-3 py-1 rounded text-sm transition-all">
                                <i class="fas fa-play mr-1"></i> Test
                            </button>
                        </div>
                    </div>
                </div>

                <div class="mt-6 p-4 bg-green-500 bg-opacity-20 rounded-lg border-l-4 border-green-400">
                    <div class="flex items-center">
                        <i class="fas fa-info-circle text-green-400 mr-3"></i>
                        <div>
                            <h4 class="font-semibold">Test All Workflow</h4>
                            <p class="text-sm text-white text-opacity-80">Run the complete workflow with a single click to test all endpoints in sequence.</p>
                        </div>
                    </div>
                    <button onclick="testAllWorkflow()" class="mt-3 bg-green-500 hover:bg-green-600 text-white px-4 py-2 rounded transition-all">
                        <i class="fas fa-play mr-2"></i> Run Complete Workflow
                    </button>
                </div>

                <div id="workflow-results" class="mt-6 bg-black bg-opacity-30 rounded p-4 font-mono text-sm max-h-40 overflow-y-auto hidden">
                    <!-- Workflow results will be displayed here -->
                </div>
            </section>

        </div>
    </div>
</div>

<!-- Footer -->
<footer class="glass-effect py-8 mt-16">
    <div class="container mx-auto px-6">
        <div class="flex flex-col md:flex-row items-center justify-between text-white text-opacity-80">
            <div class="mb-4 md:mb-0">
                <p class="font-semibold">CinéHub Enterprise © 2025</p>
                <p class="text-sm">API Documentation v1.0.0</p>
            </div>
            <div class="flex items-center space-x-6">
                <span class="text-sm">Built with Spring Framework</span>
                <div class="flex items-center space-x-2">
                    <div class="w-2 h-2 bg-green-400 rounded-full"></div>
                    <span class="text-sm font-semibold">API Online</span>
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
    // Tab functionality
    document.addEventListener('DOMContentLoaded', function() {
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

        // Endpoint search functionality
        const endpointSearch = document.getElementById('endpointSearch');
        const navLinks = document.querySelectorAll('#navLinks a');

        endpointSearch.addEventListener('input', function() {
            const searchTerm = this.value.toLowerCase();

            navLinks.forEach(link => {
                const text = link.textContent.toLowerCase();
                if (text.includes(searchTerm)) {
                    link.style.display = 'block';
                } else {
                    link.style.display = 'none';
                }
            });
        });
    });

    // Toggle collapse content
    function toggleCollapse(id) {
        const element = document.getElementById(id);
        element.classList.toggle('open');

        // Toggle icon
        const button = element.previousElementSibling.querySelector('button i');
        if (element.classList.contains('open')) {
            button.classList.remove('fa-chevron-down');
            button.classList.add('fa-chevron-up');
        } else {
            button.classList.remove('fa-chevron-up');
            button.classList.add('fa-chevron-down');
        }
    }

    // Copy to clipboard functionality
    function copyToClipboard(button, text) {
        navigator.clipboard.writeText(text).then(() => {
            button.classList.add('copied');
            button.innerHTML = '<i class="fas fa-check mr-1"></i> Copied';

            setTimeout(() => {
                button.classList.remove('copied');
                button.innerHTML = '<i class="fas fa-copy mr-1"></i> Copy';
            }, 2000);
        });
    }

    // Test endpoint functionality
    function testEndpoint(method, endpoint) {
        const responseElement = document.getElementById('films-get-all-response');
        responseElement.classList.remove('hidden');
        responseElement.innerHTML = `<div class="text-yellow-400">Sending ${method} request to ${endpoint}...</div>`;

        // Simulate API call
        setTimeout(() => {
            responseElement.innerHTML = `<div class="text-green-400">Success! Response received.</div>
                <pre class="mt-2">{
  "status": "success",
  "data": [
    {
      "idFilm": 45,
      "title": "Memento",
      "releaseYear": 2010,
      "duration": 148,
      "synopsis": "A thief who steals corporate secrets...",
      "rating": 8.8,
      "director": {
        "idDirector": 1,
        "firstName": "Christopher",
        "lastName": "Nolan"
      },
      "category": {
        "idCategory": 1,
        "name": "Sci-Fi"
      }
    }
  ]
}</pre>`;
        }, 1000);
    }

    // Clear response
    function clearResponse(elementId) {
        const responseElement = document.getElementById(elementId);
        responseElement.classList.add('hidden');
        responseElement.innerHTML = '';
    }

    // Test workflow step
    function testWorkflowStep(step) {
        const stepElement = document.getElementById(`workflow-step-${step}`);
        stepElement.classList.toggle('hidden');

        const resultsElement = document.getElementById('workflow-results');
        resultsElement.classList.remove('hidden');

        let stepDescription = '';
        switch(step) {
            case 1:
                stepDescription = 'Creating Action Category...';
                break;
            case 2:
                stepDescription = 'Creating Director (Christopher Nolan)...';
                break;
            case 3:
                stepDescription = 'Creating Film (Inception)...';
                break;
            case 4:
                stepDescription = 'Verifying Film Created...';
                break;
            case 5:
                stepDescription = 'Searching for Film...';
                break;
        }

        resultsElement.innerHTML += `<div class="text-yellow-400 mb-1">${stepDescription}</div>`;

        // Simulate API call
        setTimeout(() => {
            resultsElement.innerHTML += `<div class="text-green-400 mb-2">Step ${step} completed successfully!</div>`;
            resultsElement.scrollTop = resultsElement.scrollHeight;
        }, 1000);
    }

    // Test all workflow
    function testAllWorkflow() {
        const resultsElement = document.getElementById('workflow-results');
        resultsElement.classList.remove('hidden');
        resultsElement.innerHTML = '<div class="text-yellow-400">Starting complete workflow test...</div>';

        // Simulate running all steps
        let currentStep = 1;
        const interval = setInterval(() => {
            if (currentStep <= 5) {
                testWorkflowStep(currentStep);
                currentStep++;
            } else {
                clearInterval(interval);
                resultsElement.innerHTML += '<div class="text-green-400 font-bold mt-2">All workflow steps completed successfully!</div>';
                resultsElement.scrollTop = resultsElement.scrollHeight;
            }
        }, 1500);
    }

    // Smooth scroll for navigation links
    document.querySelectorAll('.nav-link').forEach(link => {
        link.addEventListener('click', function(e) {
            e.preventDefault();
            const targetId = this.getAttribute('href').substring(1);
            const targetElement = document.getElementById(targetId);

            if (targetElement) {
                targetElement.scrollIntoView({ behavior: 'smooth', block: 'start' });

                // Update active state
                document.querySelectorAll('.nav-link').forEach(l => l.classList.remove('active'));
                this.classList.add('active');
            }
        });
    });

    // Update active nav link on scroll
    window.addEventListener('scroll', function() {
        const sections = document.querySelectorAll('.endpoint-section');
        const navLinks = document.querySelectorAll('.nav-link');

        let current = '';
        sections.forEach(section => {
            const sectionTop = section.offsetTop;
            const sectionHeight = section.clientHeight;
            if (pageYOffset >= (sectionTop - 150)) {
                current = section.getAttribute('id');
            }
        });

        navLinks.forEach(link => {
            link.classList.remove('active');
            if (link.getAttribute('href').substring(1) === current) {
                link.classList.add('active');
            }
        });
    });
</script>

</body>
</html>