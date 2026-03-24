# INSTRUCCIONES DE INSTALACIÓN - BASE DE DATOS REFACTORIZADA

## PASO 1: Importar la base de datos original

1. Abre tu navegador y ve a: `http://localhost/phpmyadmin`
2. En el panel izquierdo, haz clic en "Nueva" para crear una base de datos
3. Nombre: `bddhospitaloruro`
4. Cotejamiento: `utf8_general_ci`
5. Haz clic en "Crear"
6. Selecciona la base de datos `bddhospitaloruro` en el panel izquierdo
7. Ve a la pestaña "Importar"
8. Haz clic en "Seleccionar archivo" y elige: `bddhospitaloruro.sql`
9. Haz clic en "Continuar" al final de la página
10. Espera a que termine la importación

## PASO 2: Aplicar la refactorización

1. Con la base de datos `bddhospitaloruro` seleccionada
2. Ve a la pestaña "SQL"
3. Abre el archivo `refactorizacion_bd_hospital.sql` con un editor de texto
4. Copia TODO el contenido
5. Pégalo en el cuadro de texto de phpMyAdmin
6. Haz clic en "Continuar"
7. Espera a que termine (puede tardar 1-2 minutos)

## PASO 3: Cargar datos iniciales

1. Ve nuevamente a la pestaña "SQL"
2. Abre el archivo `datos_iniciales.sql` con un editor de texto
3. Copia TODO el contenido
4. Pégalo en el cuadro de texto de phpMyAdmin
5. Haz clic en "Continuar"

## VERIFICACIÓN

Después de los 3 pasos, verifica que tienes:

- ✓ 30 tablas originales (modificadas)
- ✓ 27 tablas nuevas
- ✓ Total: 57 tablas en `bddhospitaloruro`

Puedes verificar en phpMyAdmin viendo la lista de tablas en el panel izquierdo.

## TABLAS NUEVAS QUE DEBERÍAS VER:

- sesiones_usuario
- auditoria_cambios
- tokens_auditoria
- fichas_emergencia
- atenciones_emergencia
- examenes_fisicos_emergencia
- horarios_medico
- horarios_enfermeria
- estado_cuenta
- cargos_paciente
- pagos
- facturas
- recetas
- recetas_detalle
- dispensaciones
- ventas_rapidas
- detalle_venta_rapida
- proveedores
- laboratorio_pedidos
- laboratorio_resultados
- rayosx_pedidos
- rayosx_resultados
- postoperatorio
- dashboard_config
- documentos_impresos
- orden_medica_detalle
- interrogatorio_detalle

## PROBLEMAS COMUNES:

**Error "tabla ya existe"**: Ignóralo, significa que ya estaba creada.

**Error de foreign key**: Asegúrate de haber importado primero `bddhospitaloruro.sql` completo.

**Timeout**: Si phpMyAdmin da timeout, divide el archivo `refactorizacion_bd_hospital.sql` en partes más pequeñas.

---

Una vez completados estos pasos, la base de datos estará lista para empezar con el desarrollo del sistema (Semana 1: Login y Admin).
