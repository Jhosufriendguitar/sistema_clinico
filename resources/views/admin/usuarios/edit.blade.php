@extends('layouts.app')

@section('content')
<div class="card" style="max-width: 800px; margin: 0 auto;">
    <div style="margin-bottom: 2rem;">
        <h1 style="font-size: 1.5rem; color: var(--texto); margin: 0;">Editar Usuario</h1>
        <p style="color: var(--text-muted); font-size: 0.9rem; margin-top: 0.25rem;">Actualiza los datos del personal o su estado de acceso.</p>
    </div>

    <form action="{{ route('usuarios.update', $usuario->id) }}" method="POST">
        @csrf
        @method('PUT')
        
        <div style="display: grid; grid-template-columns: 1fr 1fr; gap: 1.5rem; margin-bottom: 1.5rem;">
            <!-- Datos Personales -->
            <div style="grid-column: span 2;">
                <h3 style="font-size: 1rem; border-bottom: 1px solid var(--bordes); padding-bottom: 0.5rem; margin-bottom: 1rem;">Datos Personales</h3>
            </div>
            
            <div class="form-group">
                <label style="display: block; font-weight: 600; margin-bottom: 0.5rem;">CI</label>
                <input type="text" name="ci" class="form-control" style="width: 100%; padding: 0.75rem; border: 1px solid var(--bordes); border-radius: 8px; background: var(--fondo); color: var(--texto);" value="{{ old('ci', $usuario->persona->ci) }}" required>
            </div>

            <div class="form-group">
                <label style="display: block; font-weight: 600; margin-bottom: 0.5rem;">Nombre</label>
                <input type="text" name="nombre" class="form-control" style="width: 100%; padding: 0.75rem; border: 1px solid var(--bordes); border-radius: 8px; background: var(--fondo); color: var(--texto);" value="{{ old('nombre', $usuario->persona->nombre) }}" required>
            </div>

            <div class="form-group">
                <label style="display: block; font-weight: 600; margin-bottom: 0.5rem;">Apellido Paterno</label>
                <input type="text" name="apellido_paterno" class="form-control" style="width: 100%; padding: 0.75rem; border: 1px solid var(--bordes); border-radius: 8px; background: var(--fondo); color: var(--texto);" value="{{ old('apellido_paterno', $usuario->persona->apellido_paterno) }}" required>
            </div>

            <div class="form-group">
                <label style="display: block; font-weight: 600; margin-bottom: 0.5rem;">Apellido Materno</label>
                <input type="text" name="apellido_materno" class="form-control" style="width: 100%; padding: 0.75rem; border: 1px solid var(--bordes); border-radius: 8px; background: var(--fondo); color: var(--texto);" value="{{ old('apellido_materno', $usuario->persona->apellido_materno) }}">
            </div>

            <!-- Datos de Acceso -->
            <div style="grid-column: span 2; margin-top: 1rem;">
                <h3 style="font-size: 1rem; border-bottom: 1px solid var(--bordes); padding-bottom: 0.5rem; margin-bottom: 1rem;">Datos de Acceso</h3>
            </div>

            <div class="form-group">
                <label style="display: block; font-weight: 600; margin-bottom: 0.5rem;">Usuario</label>
                <input type="text" name="usuario" class="form-control" style="width: 100%; padding: 0.75rem; border: 1px solid var(--bordes); border-radius: 8px; background: var(--fondo); color: var(--texto);" value="{{ old('usuario', $usuario->usuario) }}" required>
            </div>

            <div class="form-group">
                <label style="display: block; font-weight: 600; margin-bottom: 0.5rem;">Rol</label>
                <select name="rol" class="form-control" style="width: 100%; padding: 0.75rem; border: 1px solid var(--bordes); border-radius: 8px; background: var(--fondo); color: var(--texto);" required>
                    <option value="ADMIN" {{ $usuario->rol == 'ADMIN' ? 'selected' : '' }}>Administrador</option>
                    <option value="RECEPCION" {{ $usuario->rol == 'RECEPCION' ? 'selected' : '' }}>Recepción</option>
                    <option value="MEDICO" {{ $usuario->rol == 'MEDICO' ? 'selected' : '' }}>Médico</option>
                    <option value="ENFERMERIA" {{ $usuario->rol == 'ENFERMERIA' ? 'selected' : '' }}>Enfermería</option>
                    <option value="FARMACIA" {{ $usuario->rol == 'FARMACIA' ? 'selected' : '' }}>Farmacia</option>
                    <option value="CAJA" {{ $usuario->rol == 'CAJA' ? 'selected' : '' }}>Caja</option>
                </select>
            </div>

            <div class="form-group">
                <label style="display: block; font-weight: 600; margin-bottom: 0.5rem;">Contraseña (vacío para no cambiar)</label>
                <input type="password" name="password" class="form-control" style="width: 100%; padding: 0.75rem; border: 1px solid var(--bordes); border-radius: 8px; background: var(--fondo); color: var(--texto);">
            </div>

            <div class="form-group" style="display: flex; align-items: center; gap: 0.5rem; margin-top: 1.5rem;">
                <input type="checkbox" name="activo" id="activo" {{ $usuario->activo ? 'checked' : '' }} style="width: 1.25rem; height: 1.25rem; cursor: pointer;">
                <label for="activo" style="font-weight: 600; cursor: pointer;">Usuario Activo</label>
            </div>
        </div>

        <div style="display: flex; gap: 1rem; justify-content: flex-end; margin-top: 2rem;">
            <a href="{{ route('usuarios.index') }}" class="btn" style="background: var(--fondo); border: 1px solid var(--bordes); color: var(--texto); padding: 0.75rem 1.5rem; border-radius: 8px; text-decoration: none;">Cancelar</a>
            <button type="submit" class="btn" style="background: var(--primario); color: white; border: none; padding: 0.75rem 2rem; border-radius: 8px; font-weight: 600; cursor: pointer;">Guardar Cambios</button>
        </div>
    </form>
</div>
@endsection
