<!DOCTYPE html>
<html lang="es" data-theme="INSTITUCIONAL">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>HIS - @yield('title', 'Sistema Clínico Oruro')</title>
    <!-- Fonts -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="{{ asset('css/app.css') }}">
</head>
<body>
    <div class="app-container">
        <!-- Overlay para móvil -->
        <div class="sidebar-overlay" id="sidebar-overlay" onclick="toggleSidebar()"></div>

        <!-- Sidebar -->
        <aside class="sidebar" id="sidebar">
            @include('components.sidebar')
        </aside>

        <!-- Main Wrapper -->
        <div class="main-content">
            <!-- Header -->
            <header class="header">
                @include('components.header')
            </header>

            <!-- Page Content -->
            <main class="p-6">
                @yield('content')
            </main>

            <!-- Footer -->
            <footer class="footer p-6 text-center text-muted">
                &copy; {{ date('Y') }} Policlínica Oruro. Todos los derechos reservados.
            </footer>
        </div>
    </div>

    <script>
        // Basic sidebar toggle for mobile
        function toggleSidebar() {
            document.getElementById('sidebar').classList.toggle('active');
            document.getElementById('sidebar-overlay').classList.toggle('active');
        }

        // Dark Mode Toggle
        function toggleDarkMode() {
            const isDark = document.documentElement.getAttribute('data-mode') === 'dark';
            const newMode = isDark ? 'light' : 'dark';
            document.documentElement.setAttribute('data-mode', newMode);
            localStorage.setItem('theme-mode', newMode);
            updateDarkModeIcon(newMode);
        }

        function updateDarkModeIcon(mode) {
            const icon = document.getElementById('dark-mode-icon');
            if (icon) {
                icon.className = mode === 'dark' ? 'fas fa-sun' : 'fas fa-moon';
            }
        }

        // Initial Load
        document.addEventListener('DOMContentLoaded', () => {
            const savedMode = localStorage.getItem('theme-mode') || 'light';
            document.documentElement.setAttribute('data-mode', savedMode);
            updateDarkModeIcon(savedMode);
        });
    </script>
</body>
</html>
