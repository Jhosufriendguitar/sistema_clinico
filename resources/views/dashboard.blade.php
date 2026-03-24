@extends('layouts.app')

@section('title', 'Dashboard Principal')

@section('content')
<div class="card">
    <h1 style="color: var(--primary); margin-bottom: 0.5rem;">Hola, Bienvenido al Sistema Clínico</h1>
    <p class="text-muted">Este es un adelanto de cómo se verá el sistema. Puedes probar los temas en la parte superior derecha.</p>
</div>

<div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(280px, 1fr)); gap: 1.5rem;">
    <!-- Estadísticas Rápidas -->
    <div class="card" style="border-left: 4px solid var(--primary-light);">
        <div style="font-size: 0.875rem; font-weight: 600; color: var(--text-muted);">PACIENTES INTERNADOS</div>
        <div style="font-size: 2rem; font-weight: 700; margin: 0.5rem 0;">24</div>
        <div style="font-size: 0.75rem; color: var(--accent);">↑ 12% desde ayer</div>
    </div>

    <div class="card" style="border-left: 4px solid var(--accent);">
        <div style="font-size: 0.875rem; font-weight: 600; color: var(--text-muted);">CAMAS DISPONIBLES</div>
        <div style="font-size: 2rem; font-weight: 700; margin: 0.5rem 0;">12 / 30</div>
        <div style="background: #e2e8f0; height: 8px; border-radius: 4px;">
            <div style="background: var(--accent); width: 40%; height: 100%; border-radius: 4px;"></div>
        </div>
    </div>

    <div class="card" style="border-left: 4px solid #f59e0b;">
        <div style="font-size: 0.875rem; font-weight: 600; color: var(--text-muted);">CITAS PARA HOY</div>
        <div style="font-size: 2rem; font-weight: 700; margin: 0.5rem 0;">18</div>
        <div style="font-size: 0.75rem; color: var(--text-muted);">8 Atendidas | 10 Pendientes</div>
    </div>
</div>

<div class="card" style="margin-top: 2rem;">
    <h3 style="margin-bottom: 1rem;">Pacientes Recientes</h3>
    <table style="width: 100%; border-collapse: collapse;">
        <thead>
            <tr style="text-align: left; border-bottom: 2px solid var(--border);">
                <th style="padding: 1rem;">PACIENTE</th>
                <th style="padding: 1rem;">INGRESO</th>
                <th style="padding: 1rem;">ESTADO</th>
                <th style="padding: 1rem;">MÉDICO</th>
            </tr>
        </thead>
        <tbody>
            <tr style="border-bottom: 1px solid var(--border);">
                <td style="padding: 1rem;">Juan Pérez Gómez</td>
                <td style="padding: 1rem;">{{ now()->format('d/m/Y') }}</td>
                <td style="padding: 1rem;"><span style="background: #dcfce7; color: #166534; padding: 0.25rem 0.5rem; border-radius: 999px; font-size: 0.75rem; font-weight: 600;">Estable</span></td>
                <td style="padding: 1rem;">Dr. Carlos López</td>
            </tr>
            <tr style="border-bottom: 1px solid var(--border);">
                <td style="padding: 1rem;">María García</td>
                <td style="padding: 1rem;">{{ now()->subDay()->format('d/m/Y') }}</td>
                <td style="padding: 1rem;"><span style="background: #fee2e2; color: #991b1b; padding: 0.25rem 0.5rem; border-radius: 999px; font-size: 0.75rem; font-weight: 600;">Urgencia</span></td>
                <td style="padding: 1rem;">Dra. Elena Martínez</td>
            </tr>
        </tbody>
    </table>
</div>
@endsection
