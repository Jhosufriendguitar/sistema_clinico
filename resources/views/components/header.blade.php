<div style="display: flex; justify-content: space-between; align-items: center; width: 100%;">
    <div style="display: flex; align-items: center; gap: 1rem;">
        <!-- Toggle para escritorio (Comprimir) -->
        <button onclick="toggleCompress()" class="btn hidden-mobile" style="background: transparent; color: var(--texto); border: 1px solid var(--bordes); padding: 5px 10px;">
            <i class="fas fa-bars"></i>
        </button>
        <!-- Toggle para móvil (Abrir/Cerrar) -->
        <button onclick="toggleSidebar()" class="btn show-mobile" style="background: transparent; color: var(--texto); border: 1px solid var(--bordes); padding: 5px 10px; display: none;">
            <i class="fas fa-bars"></i>
        </button>
        <span style="font-weight: 500; color: var(--text-muted); font-size: 0.9rem;">Panel de Control</span>
    </div>

    <div style="display: flex; align-items: center; gap: 1.5rem;">
        <!-- Botón Modo Oscuro -->
        <button onclick="toggleDarkMode()" class="btn" style="background: transparent; color: var(--texto); border: 1px solid var(--bordes); padding: 5px 10px; border-radius: 6px;">
            <i id="dark-mode-icon" class="fas fa-moon"></i>
        </button>

        <!-- Selector de Tema (Modelado según dashboard.html) -->
        <div style="display: flex; align-items: center; gap: 0.5rem;">
            <i class="fas fa-palette" style="color: var(--primario);"></i>
            <select onchange="document.documentElement.setAttribute('data-theme', this.value)" style="padding: 0.4rem; border-radius: 6px; border: 1px solid var(--bordes); font-size: 0.8rem; background: var(--tarjetas); color: var(--texto);">
                <option value="INSTITUCIONAL">Institucional</option>
                <option value="AZUL_PROFESIONAL">Azul Profesional</option>
                <option value="VERDE_SALUD">Verde Salud</option>
                <option value="AZUL_MEDICO">Celeste Médico</option>
            </select>
        </div>

        <div style="display: flex; align-items: center; gap: 0.75rem; border-left: 1px solid var(--bordes); padding-left: 1.5rem;">
            <div style="text-align: right; display: none; display: block;">
                <div style="font-weight: 600; font-size: 0.85rem; color: var(--texto);">Admin Usuario</div>
                <div style="font-size: 0.75rem; color: var(--text-muted);">Administrador</div>
            </div>
            <div style="width: 36px; height: 36px; background: var(--primario); border-radius: 50%; display: flex; align-items: center; justify-content: center; color: white; font-weight: bold; font-size: 0.9rem;">
                A
            </div>
        </div>
    </div>
</div>

<script>
    function toggleCompress() {
        const sidebar = document.getElementById('sidebar');
        const main = document.querySelector('.main-content');
        sidebar.classList.toggle('mini');
        main.classList.toggle('expanded');
    }
</script>
