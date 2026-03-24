<div class="sidebar-header">
    <div class="logo-container">
        <img src="{{ asset('img/logo.png') }}" alt="Logo" class="logo-img">
        <span class="logo-text" style="font-weight: 700; font-size: 1.1rem; color: white;">Clínica Oruro</span>
    </div>
</div>

    <div class="nav-links">
        <a href="{{ route('dashboard') }}" class="nav-item {{ request()->routeIs('dashboard') ? 'active' : '' }}">
            <i class="fas fa-th-large"></i>
            <span class="nav-text">Dashboard</span>
        </a>

        <div class="nav-links" style="padding-top: 0.5rem;">
            <div style="padding: 0 1.5rem; font-size: 0.75rem; text-transform: uppercase; color: rgba(255,255,255,0.5); margin-bottom: 0.5rem;">Módulos</div>
            <a href="#" class="nav-item">
                <i class="fas fa-user-plus"></i>
                <span class="nav-text">Recepción</span>
            </a>
            <a href="#" class="nav-item">
                <i class="fas fa-user-md"></i>
                <span class="nav-text">Médico</span>
            </a>
            <a href="#" class="nav-item">
                <i class="fas fa-user-nurse"></i>
                <span class="nav-text">Enfermería</span>
            </a>
            <a href="#" class="nav-item">
                <i class="fas fa-pills"></i>
                <span class="nav-text">Farmacia</span>
            </a>
            <a href="#" class="nav-item">
                <i class="fas fa-cash-register"></i>
                <span class="nav-text">Caja</span>
            </a>
        </div>

        <div class="nav-links" style="padding-top: 1rem;">
            <div style="padding: 0 1.5rem; font-size: 0.75rem; text-transform: uppercase; color: rgba(255,255,255,0.5); margin-bottom: 0.5rem;">Sistema</div>
            <a href="{{ route('usuarios.index') }}" class="nav-item {{ request()->routeIs('usuarios.*') ? 'active' : '' }}">
                <i class="fas fa-users"></i>
                <span class="nav-text">Usuarios</span>
            </a>
            <a href="#" class="nav-item">
                <i class="fas fa-cog"></i>
                <span class="nav-text">Configuración</span>
            </a>
        </div>
    </div>
<!-- FontAwesome for icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
