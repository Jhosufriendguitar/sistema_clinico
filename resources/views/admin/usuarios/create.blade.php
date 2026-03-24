@extends('layouts.app')

@section('content')
<div class="card" style="max-width: 800px; margin: 0 auto;">
    <div style="margin-bottom: 2rem;">
        <h1 style="font-size: 1.5rem; color: var(--texto); margin: 0;">Nuevo Usuario</h1>
        <p style="color: var(--text-muted); font-size: 0.9rem; margin-top: 0.25rem;">Completa los datos del personal para registrarlo en el sistema.</p>
    </div>

    <form action="{{ route('usuarios.store') }}" method="POST">
        @csrf
        
        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem; margin-bottom: 1.5rem;">
            <!-- Datos Personales -->
            <div style="grid-column: span 2;">
                <h3 style="font-size: 1rem; border-bottom: 1px solid var(--bordes); padding-bottom: 0.5rem; margin-bottom: 1rem;">Datos Personales</h3>
            </div>
            
            <div class="form-group">
                <label style="display: block; font-weight: 600; margin-bottom: 0.5rem;">CI</label>
                <input type="text" name="ci" class="form-control" style="width: 100%; padding: 0.75rem; border: 1px solid var(--bordes); border-radius: 8px; background: var(--fondo); color: var(--texto);" value="{{ old('ci') }}" required>
                @error('ci') <small style="color: #F56565;">{{ $message }}</small> @enderror
            </div>

            <div class="form-group">
                <label style="display: block; font-weight: 600; margin-bottom: 0.5rem;">Nombre</label>
                <input type="text" name="nombre" class="form-control" style="width: 100%; padding: 0.75rem; border: 1px solid var(--bordes); border-radius: 8px; background: var(--fondo); color: var(--texto);" value="{{ old('nombre') }}" required>
            </div>

            <div class="form-group">
                <label style="display: block; font-weight: 600; margin-bottom: 0.5rem;">Apellido Paterno</label>
                <input type="text" name="apellido_paterno" class="form-control" style="width: 100%; padding: 0.75rem; border: 1px solid var(--bordes); border-radius: 8px; background: var(--fondo); color: var(--texto);" value="{{ old('apellido_paterno') }}" required>
            </div>

            <div class="form-group">
                <label style="display: block; font-weight: 600; margin-bottom: 0.5rem;">Apellido Materno</label>
                <input type="text" name="apellido_materno" class="form-control" style="width: 100%; padding: 0.75rem; border: 1px solid var(--bordes); border-radius: 8px; background: var(--fondo); color: var(--texto);" value="{{ old('apellido_materno') }}">
            </div>

            <!-- Datos de Acceso -->
            <div style="grid-column: span 2; margin-top: 1rem;">
                <h3 style="font-size: 1rem; border-bottom: 1px solid var(--bordes); padding-bottom: 0.5rem; margin-bottom: 1rem;">Datos de Acceso</h3>
            </div>

            <div class="form-group">
                <label style="display: block; font-weight: 600; margin-bottom: 0.5rem;">Usuario</label>
                <input type="text" name="usuario" class="form-control" style="width: 100%; padding: 0.75rem; border: 1px solid var(--bordes); border-radius: 8px; background: var(--fondo); color: var(--texto);" value="{{ old('usuario') }}" required>
                @error('usuario') <small style="color: #F56565;">{{ $message }}</small> @enderror
            </div>

            <div class="form-group">
                <label style="display: block; font-weight: 600; margin-bottom: 0.5rem;">Rol</label>
                <select name="rol" class="form-control" style="width: 100%; padding: 0.75rem; border: 1px solid var(--bordes); border-radius: 8px; background: var(--fondo); color: var(--texto);" required>
                    <option value="ADMIN">Administrador</option>
                    <option value="RECEPCION">Recepción</option>
                    <option value="MEDICO">Médico</option>
                    <option value="ENFERMERIA">Enfermería</option>
                    <option value="FARMACIA">Farmacia</option>
                    <option value="CAJA">Caja</option>
                </select>
            </div>

            <div class="form-group">
                <label style="display: block; font-weight: 600; margin-bottom: 0.5rem;">Contraseña</label>
                <input type="password" name="password" class="form-control" style="width: 100%; padding: 0.75rem; border: 1px solid var(--bordes); border-radius: 8px; background: var(--fondo); color: var(--texto);" required>
            </div>
        </div>

        <div style="display: flex; gap: 1rem; justify-content: flex-end; margin-top: 2rem;">
            <a href="{{ route('usuarios.index') }}" class="btn" style="background: var(--fondo); border: 1px solid var(--bordes); color: var(--texto); padding: 0.75rem 1.5rem; border-radius: 8px; text-decoration: none;">Cancelar</a>
            <button type="submit" class="btn" style="background: var(--primario); color: white; border: none; padding: 0.75rem 2rem; border-radius: 8px; font-weight: 600; cursor: pointer;">Guardar Usuario</button>
        </div>
    </form>
</div>
@endsection
