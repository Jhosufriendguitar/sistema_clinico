@extends('layouts.app')

@section('content')
<div class="card">
    <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 2rem;">
        <div>
            <h1 style="font-size: 1.5rem; color: var(--texto); margin: 0;">Gestión de Usuarios</h1>
            <p style="color: var(--text-muted); font-size: 0.9rem; margin-top: 0.25rem;">Administra el personal del sistema y sus permisos.</p>
        </div>
        <a href="{{ route('usuarios.create') }}" class="btn" style="background: var(--primario); color: white; padding: 0.75rem 1.5rem; border-radius: 8px; text-decoration: none; font-weight: 600;">
            <i class="fas fa-plus" style="margin-right: 0.5rem;"></i> Nuevo Usuario
        </a>
    </div>

    <!-- Filtros y Búsqueda -->
    <div style="margin-bottom: 1.5rem;">
        <form action="{{ route('usuarios.index') }}" method="GET" style="display: flex; gap: 1rem;">
            <input type="text" name="search" value="{{ request('search') }}" placeholder="Buscar por CI, nombre o usuario..." 
                   class="form-control" style="max-width: 400px; padding: 0.75rem; border: 1px solid var(--bordes); border-radius: 8px; background: var(--fondo); color: var(--texto);">
            <button type="submit" class="btn" style="background: var(--tarjetas); border: 1px solid var(--bordes); color: var(--texto); padding: 0.75rem 1.25rem; border-radius: 8px; cursor: pointer;">
                <i class="fas fa-search"></i>
            </button>
        </form>
    </div>

    @if(session('success'))
        <div style="background: #C6F6D5; color: #22543D; padding: 1rem; border-radius: 8px; margin-bottom: 1.5rem;">
            {{ session('success') }}
        </div>
    @endif

    <!-- Tabla -->
    <div style="overflow-x: auto;">
        <table style="width: 100%; border-collapse: collapse; text-align: left;">
            <thead>
                <tr style="border-bottom: 2px solid var(--bordes);">
                    <th style="padding: 1rem; color: var(--text-muted); font-weight: 600;">Usuario</th>
                    <th style="padding: 1rem; color: var(--text-muted); font-weight: 600;">Nombre Completo</th>
                    <th style="padding: 1rem; color: var(--text-muted); font-weight: 600;">CI</th>
                    <th style="padding: 1rem; color: var(--text-muted); font-weight: 600;">Rol</th>
                    <th style="padding: 1rem; color: var(--text-muted); font-weight: 600;">Estado</th>
                    <th style="padding: 1rem; color: var(--text-muted); font-weight: 600;">Acciones</th>
                </tr>
            </thead>
            <tbody>
                @foreach($usuarios as $usuario)
                <tr style="border-bottom: 1px solid var(--bordes);">
                    <td style="padding: 1rem; font-weight: 500;">{{ $usuario->usuario }}</td>
                    <td style="padding: 1rem;">{{ $usuario->persona->nombre }} {{ $usuario->persona->apellido_paterno }}</td>
                    <td style="padding: 1rem; color: var(--text-muted);">{{ $usuario->persona->ci }}</td>
                    <td style="padding: 1rem;">
                        <span style="background: var(--primario); color: white; padding: 0.25rem 0.75rem; border-radius: 20px; font-size: 0.8rem; font-weight: 600;">
                            {{ $usuario->rol }}
                        </span>
                    </td>
                    <td style="padding: 1rem;">
                        @if($usuario->activo)
                            <span style="color: #48BB78; font-size: 0.9rem;"><i class="fas fa-check-circle"></i> Activo</span>
                        @else
                            <span style="color: #F56565; font-size: 0.9rem;"><i class="fas fa-times-circle"></i> Inactivo</span>
                        @endif
                    </td>
                    <td style="padding: 1rem;">
                        <div style="display: flex; gap: 0.75rem;">
                            <a href="{{ route('usuarios.edit', $usuario->id) }}" style="color: var(--texto); opacity: 0.7;"><i class="fas fa-edit"></i></a>
                        </div>
                    </td>
                </tr>
                @endforeach
            </tbody>
        </table>
    </div>

    <div style="margin-top: 1.5rem;">
        {{ $usuarios->links() }}
    </div>
</div>
@endsection
