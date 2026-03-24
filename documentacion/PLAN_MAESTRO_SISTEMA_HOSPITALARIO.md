# PLAN MAESTRO - SISTEMA DE GESTIÓN HOSPITALARIA
## Policlínica Oruro - HIS (Hospital Information System)

---

# PARTE 1: LÓGICA DE NEGOCIO CONSOLIDADA

## MAPA DE ACTORES Y ROLES

```
┌─────────────────────────────────────────────────────────────────────────────┐
│                        SISTEMA HOSPITALARIO HIS                             │
├──────────────┬──────────────┬──────────────┬──────────────┬────────────────┤
│  ADMIN       │  RECEPCIÓN   │   MÉDICO     │  ENFERMERÍA  │   EMERGENCIAS  │
│  (Arquitecto)│  (Puerta)    │   (Eje)      │  (Cuidado)   │   (Urgencias)  │
├──────────────┼──────────────┼──────────────┼──────────────┼────────────────┤
│ Crea usuarios│ Registra     │ Citas        │ Kardex       │ Triage         │
│ CRUD infra.  │ pacientes    │ Interrogat.  │ Notas enf.   │ Atención inm.  │
│ Salas/camas  │ Citas médicas│ Examen esp.  │ Signos vital.│ Examen físico  │
│ Instituciones│ Pase emerg.  │ Orden médica │ Medicamentos │ Diagnóstico    │
│ Horarios enf.│ Cobros/caja  │ Cirugía      │ Horarios     │ Destino pacte. │
│ Sesiones     │ Reportes     │ Epicrisis    │ Reportes     │ Completar reg. │
└──────────────┴──────────────┴──────────────┴──────────────┴────────────────┘
┌──────────────┬──────────────┬──────────────┬──────────────┐
│  FARMACIA    │    CAJA      │ LABORATORIO  │   RAYOS X    │
│  (Inventario)│  (Finanzas)  │  (Estudios)  │  (Imágenes)  │
├──────────────┼──────────────┼──────────────┼──────────────┤
│ CRUD medic.  │ Estado cuenta│ Resultados   │ Imágenes PNG │
│ Lotes/stock  │ Cobros       │ Subir docs   │ Subir imgs   │
│ Proveedores  │ Facturación  │ Reg. rápido  │ Reg. rápido  │
│ Recetas      │ Reportes     │ Reportes     │ Reportes     │
│ Venta rápida │ Arqueo caja  │              │              │
└──────────────┴──────────────┴──────────────┴──────────────┘
```

---

## FLUJOS PRINCIPALES DEL SISTEMA

### FLUJO 1: REGISTRO DE PACIENTE (2 FASES)

```
FASE 1 - REGISTRO BÁSICO (Recepción/Emergencias)
┌─────────────────────────────────────────────────┐
│  CI + Nombre + Apellido + Celular               │
│  → genera código PAC-YYYY-NNN                   │
│  → flag: completado = FALSE                     │
│  → tipo_registro = 'BASICO'                     │
└──────────────────┬──────────────────────────────┘
                   │
         ¿Se interna?
         /          \
       NO            SÍ
       │              │
  Queda básico    FASE 2 - ADMISIÓN COMPLETA
  (citas/emerg.)  ┌──────────────────────────────┐
                  │ + Fecha nacimiento, sexo      │
                  │ + Estado civil                │
                  │ + Apellido casada (si aplica) │
                  │ + Profesión, dirección        │
                  │ + Familiar responsable        │
                  │ + Institución/seguro          │
                  │ + Médico asignado             │
                  │ + Sala/cama                   │
                  │ → completado = TRUE           │
                  └──────────────────────────────┘
```

### FLUJO 2: CICLO COMPLETO DE INTERNACIÓN

```
RECEPCIÓN          EMERGENCIAS        MÉDICO              ENFERMERÍA
    │                   │                │                     │
    ▼                   ▼                │                     │
Registro          Triage (ROJO/         │                     │
básico ──────────►NARANJA/AMARILLO/     │                     │
    │             VERDE/AZUL)           │                     │
    │                   │               │                     │
    │             Atención:             │                     │
    │             - Motivo consulta     │                     │
    │             - Enfermedad actual   │                     │
    │             - Examen físico gral  │                     │
    │             - Signos vitales      │                     │
    │             - Examen segmentario  │                     │
    │             - Diagnóstico         │                     │
    │             - Tratamiento         │                     │
    │                   │               │                     │
    │             DESTINO:              │                     │
    │             ALTA/OBSERVACIÓN/     │                     │
    │             HOSPITALIZACIÓN ──────►                     │
    │                                   │                     │
    ▼                                   ▼                     │
Admisión ──────────────────────► Interrogatorio              │
completa                         (signos vitales +           │
(sala/cama)                      anamnesis)                  │
                                        │                     │
                                 Examen especialidad          │
                                 (opcional)                   │
                                        │                     │
                                 Orden Médica ───────────────►│
                                 (evolución +                 │
                                  instrucciones)              ▼
                                        │              Kardex enfermería
                                        │              (tarjetas individ.)
                                        │                     │
                                        │              Notas enfermería
                                        │                     │
                                 ¿Cirugía?                    │
                                 Solicitud quirófano          │
                                 Consentimiento informado     │
                                 Descripción operación        │
                                 Postoperatorio               │
                                        │                     │
                                 EPICRISIS ──────────────────►│
                                 (alta médica)                │
                                        │                     │
                                        ▼                     │
                                 ESTADO DE CUENTA             │
                                 (cargos acumulados)          │
                                        │                     │
                                        ▼                     │
                                 CAJA: Facturación final      │
                                 → Libera cama automático     │
```

### FLUJO 3: CICLO DE ÓRDENES Y CARGOS

```
MÉDICO crea orden ──► CARGO PREVENTIVO en cuenta
         │
         ▼
FARMACIA/LAB/RX recibe pedido
         │
    ¿Se realizó?
    /           \
  SÍ             NO
   │              │
Confirma ──►   Token Auditor
Cargo real     + Justificación
               → Cancela cargo
                 preventivo
```

### FLUJO 4: REGISTRO RÁPIDO (Servicios externos)

```
Persona llega solo por:
Farmacia / Laboratorio / Rayos X / Inyectable

→ Datos mínimos: Nombre + CI
→ Sin seguro, sin historial completo
→ Cargo directo a caja
→ Farmacia descuenta stock
→ Lab/RX sube resultado
```

---

## REGLAS DE NEGOCIO CRÍTICAS

```
REGLA 1 - ESCUDO ENFERMERÍA:
  Enfermería NO puede registrar medicamento sin Orden Médica activa.
  Excepción: Emergencias (con alerta al auditor en máx. 2h).

REGLA 2 - INTEGRIDAD DEL ALTA:
  No se puede dar alta si existen:
  - Órdenes médicas pendientes
  - Cargos sin confirmar
  - Epicrisis sin firmar
  - Cuenta sin cerrar

REGLA 3 - TOKEN DE AUDITORÍA:
  Cualquier eliminación o modificación de datos ya guardados
  requiere Token del Auditor + justificación escrita.

REGLA 4 - CARGOS AUTOMÁTICOS:
  Se generan automáticamente al:
  - Asignar cama → cargo por día
  - Despachar medicamento → cargo farmacia
  - Realizar cirugía → cargo quirófano
  - Solicitar examen → cargo preventivo (se confirma al subir resultado)
  - Atención médica → cargo honorarios (configurable/variable)

REGLA 5 - PRIVACIDAD MÉDICO:
  Médico puede bloquear su paciente para atención exclusiva.
  Solo Admin puede desbloquear.

REGLA 6 - ALERTA REGULARIZACIÓN:
  Paciente de emergencia sin datos completos después de 4h
  → Notificación automática a Admisión.

REGLA 7 - CONSENTIMIENTO QUIRÚRGICO:
  Alerta roja en panel médico hasta que consentimiento
  esté marcado como firmado/subido.

REGLA 8 - APELLIDO CASADA:
  Campo solo visible si estado_civil = CASADO/A o VIUDO/A.

REGLA 9 - MENOR DE EDAD:
  Si paciente es menor → campos obligatorios: Nombre Padre + Nombre Madre.

REGLA 10 - USUARIO ÚNICO:
  Sistema no permite usuarios duplicados.
  Admin puede ver contraseña con "ojito" (solo Admin).
```

---

# PARTE 2: ANÁLISIS DE LA BASE DE DATOS ACTUAL

## LO QUE EXISTE (bddhospitaloruro.sql)

```
TABLAS EXISTENTES:
✓ persona              - Datos demográficos básicos
✓ empleado             - Personal + credenciales
✓ admision             - Internación del paciente
✓ asignacion_cama      - Historial de camas
✓ cama                 - Camas físicas
✓ sala                 - Salas del hospital
✓ pabellom             - Pabellones (typo: pabellom)
✓ institucion          - Empresas/seguros
✓ cita_medica          - Citas médicas
✓ interrogatorio       - Signos vitales + diagnóstico ingreso
✓ examen               - Examen de especialidad
✓ orden_medica         - Prescripciones médicas
✓ orden                - Detalle de medicamentos en orden
✓ kardex_de_enfermeria - Kardex enfermería
✓ notas_enfermeria     - Notas de enfermería
✓ quirofano            - Quirófanos disponibles
✓ solicitud_quirofano  - Solicitudes de quirófano
✓ descripcion_operacion- Descripción de cirugía
✓ consentimiento       - Consentimiento informado
✓ intervencionistas    - Equipo quirúrgico
✓ epicrisis            - Alta médica
✓ encargado            - Empleado asignado a admisión
✓ familia_responsable  - Familiar del paciente
✓ medicamento          - Catálogo de medicamentos
✓ lote                 - Lotes con vencimiento
✓ marca                - Marcas de medicamentos
✓ tipo                 - Tipos de medicamentos
✓ venta                - Ventas de farmacia
✓ entrega              - Detalle de venta
✓ plan_cuenta          - Plan de cuentas
✓ tipo_cuenta          - Tipos de cuenta
✓ transaccion          - Transacciones financieras
✓ detalle_pagos        - Detalle de pagos
✓ tipo_admision        - Tipos de admisión
```

## LO QUE FALTA (TABLAS A AGREGAR EN REFACTORIZACIÓN)

```
NUEVAS TABLAS NECESARIAS:
✗ paciente             - Flag tipo_registro, completado, código único
✗ horarios_medico      - Configuración de agenda por médico
✗ fichas_emergencia    - Triage y fichas de emergencia
✗ atenciones_emergencia- Atención completa en emergencias
✗ examenes_fisicos_emergencia - Examen segmentario
✗ sesiones_usuario     - Control de sesiones activas
✗ auditoria_cambios    - Log de cambios del sistema
✗ tokens_auditoria     - Tokens para edición/eliminación
✗ cargos_paciente      - Cargos acumulados por paciente
✗ estado_cuenta        - Estado de cuenta en tiempo real
✗ facturas             - Facturas generadas
✗ pagos                - Registro de pagos
✗ recetas              - Recetas médicas digitales
✗ recetas_detalle      - Detalle de receta
✗ dispensaciones       - Despacho de farmacia
✗ ventas_rapidas       - Ventas sin paciente registrado
✗ detalle_venta_rapida - Detalle de venta rápida
✗ proveedores          - Proveedores de farmacia
✗ horarios_enfermeria  - Turnos de enfermería
✗ cambios_turno        - Cambios de turno (reemplazo/descuento)
✗ laboratorio_pedidos  - Pedidos de laboratorio
✗ laboratorio_resultados- Resultados de laboratorio
✗ rayosx_pedidos       - Pedidos de rayos X
✗ rayosx_resultados    - Resultados/imágenes de rayos X
✗ postoperatorio       - Informe postoperatorio
✗ dashboard_config     - Preferencias de tema por usuario
✗ documentos_impresos  - Auditoría de impresiones
✗ interrogatorio_detalle- Anamnesis detallada
✗ orden_medica_detalle - Detalle de órdenes médicas

COLUMNAS A AGREGAR EN TABLAS EXISTENTES:
persona:
  + apellido_materno    (separar apellidos)
  + apellido_casada     (solo si casada/viuda)
  + nombre_padre        (si es menor)
  + nombre_madre        (si es menor)
  + tipo_registro       (BASICO/COMPLETO)
  + completado          (boolean)
  + codigo_paciente     (PAC-YYYY-NNN)

empleado:
  + rol                 (ADMIN/RECEPCION/MEDICO/ENFERMERIA/EMERGENCIA/FARMACIA/CAJA/LABORATORIO/RAYOSX)
  + activo              (boolean)
  + fecha_creacion
  + ultimo_acceso

admision:
  + tipo_origen         (EMERGENCIA/CONSULTA/DIRECTO/TRASLADO)
  + tipo_urgencia       (ELECTIVA/URGENTE/EMERGENCIA)
  + diagnostico_ingreso (text)
  + numero_historia     (HCE-YYYY-NNN)
  + estado              (ACTIVA/ALTA/PENDIENTE_PAGO)

kardex_de_enfermeria:
  + cuidados_enfermeria (text)
  + dieta               (varchar)
  + alergia             (varchar)
  + peso                (varchar)
  + habilitado          (boolean)

interrogatorio:
  + frecuencia_cardiaca (varchar)
  + saturacion_o2       (varchar)
  + glasgow_ocular      (int)
  + glasgow_verbal      (int)
  + glasgow_motor       (int)
  + glasgow_total       (int - calculado)
  + imc                 (float - calculado)
  + anamnesis_detalle   (text)
```

---

# PARTE 3: PLAN DE REFACTORIZACIÓN DE BASE DE DATOS

## PASO 1 - Correcciones y mejoras en tablas existentes

```sql
-- Correcciones de typos y mejoras en persona
ALTER TABLE persona
  ADD COLUMN apellido_paterno VARCHAR(100) AFTER apellido,
  ADD COLUMN apellido_materno VARCHAR(100) AFTER apellido_paterno,
  ADD COLUMN apellido_casada VARCHAR(100) AFTER apellido_materno,
  ADD COLUMN nombre_padre VARCHAR(200) AFTER apellido_casada,
  ADD COLUMN nombre_madre VARCHAR(200) AFTER nombre_padre,
  ADD COLUMN tipo_registro ENUM('BASICO','COMPLETO') DEFAULT 'BASICO',
  ADD COLUMN completado BOOLEAN DEFAULT FALSE,
  ADD COLUMN codigo_paciente VARCHAR(20) UNIQUE;

-- Mejoras en empleado (roles y control de sesión)
ALTER TABLE empleado
  ADD COLUMN rol ENUM('ADMIN','RECEPCION','MEDICO','ENFERMERIA',
                      'EMERGENCIA','FARMACIA','CAJA','LABORATORIO','RAYOSX') DEFAULT 'RECEPCION',
  ADD COLUMN activo BOOLEAN DEFAULT TRUE,
  ADD COLUMN fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
  ADD COLUMN ultimo_acceso DATETIME;

-- Mejoras en admision
ALTER TABLE admision
  ADD COLUMN tipo_origen ENUM('EMERGENCIA','CONSULTA','DIRECTO','TRASLADO') DEFAULT 'DIRECTO',
  ADD COLUMN tipo_urgencia ENUM('ELECTIVA','URGENTE','EMERGENCIA') DEFAULT 'ELECTIVA',
  ADD COLUMN diagnostico_ingreso TEXT,
  ADD COLUMN numero_historia VARCHAR(20) UNIQUE,
  ADD COLUMN estado ENUM('ACTIVA','ALTA','PENDIENTE_PAGO') DEFAULT 'ACTIVA',
  ADD COLUMN empleado_enfermera INT(11),
  ADD FOREIGN KEY (empleado_enfermera) REFERENCES empleado(idempleado);

-- Mejoras en kardex_de_enfermeria
ALTER TABLE kardex_de_enfermeria
  ADD COLUMN cuidados_enfermeria TEXT,
  ADD COLUMN dieta VARCHAR(200),
  ADD COLUMN alergia VARCHAR(200),
  ADD COLUMN peso VARCHAR(20),
  ADD COLUMN habilitado BOOLEAN DEFAULT TRUE,
  ADD COLUMN diagnostico_dx TEXT;

-- Mejoras en interrogatorio
ALTER TABLE interrogatorio
  ADD COLUMN frecuencia_cardiaca VARCHAR(20),
  ADD COLUMN saturacion_o2 VARCHAR(20),
  ADD COLUMN glasgow_ocular TINYINT,
  ADD COLUMN glasgow_verbal TINYINT,
  ADD COLUMN glasgow_motor TINYINT,
  ADD COLUMN glasgow_total TINYINT,
  ADD COLUMN imc FLOAT,
  ADD COLUMN anamnesis_detalle TEXT,
  ADD COLUMN estado_general ENUM('BUENO','REGULAR','MALO') DEFAULT 'BUENO',
  ADD COLUMN conciencia ENUM('LUCIDO','SOMNOLIENTO','ESTUPOROSO','COMATOSO'),
  ADD COLUMN piel_mucosas VARCHAR(500);

-- Corrección typo pabellom → pabellon (renombrar columna)
ALTER TABLE pabellom RENAME TO pabellon;
ALTER TABLE sala CHANGE pabellom_idpabellom pabellon_idpabellon INT(11) NOT NULL;
```

## PASO 2 - Nuevas tablas del sistema

```sql
-- Control de sesiones de usuario
CREATE TABLE sesiones_usuario (
  idsesion INT(11) NOT NULL AUTO_INCREMENT,
  empleado_idempleado INT(11) NOT NULL,
  token_sesion VARCHAR(255) NOT NULL,
  ip_acceso VARCHAR(45),
  dispositivo VARCHAR(200),
  fecha_inicio DATETIME DEFAULT CURRENT_TIMESTAMP,
  fecha_fin DATETIME,
  activa BOOLEAN DEFAULT TRUE,
  PRIMARY KEY (idsesion),
  FOREIGN KEY (empleado_idempleado) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Auditoría de cambios
CREATE TABLE auditoria_cambios (
  idauditoria INT(11) NOT NULL AUTO_INCREMENT,
  tabla_afectada VARCHAR(100),
  accion ENUM('INSERT','UPDATE','DELETE'),
  id_registro INT(11),
  datos_anteriores JSON,
  datos_nuevos JSON,
  empleado_idempleado INT(11),
  fecha_cambio DATETIME DEFAULT CURRENT_TIMESTAMP,
  justificacion TEXT,
  PRIMARY KEY (idauditoria),
  FOREIGN KEY (empleado_idempleado) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Tokens de auditoría para edición/eliminación
CREATE TABLE tokens_auditoria (
  idtoken INT(11) NOT NULL AUTO_INCREMENT,
  token VARCHAR(20) NOT NULL UNIQUE,
  empleado_solicitante INT(11) NOT NULL,
  empleado_auditor INT(11),
  motivo TEXT,
  usado BOOLEAN DEFAULT FALSE,
  fecha_creacion DATETIME DEFAULT CURRENT_TIMESTAMP,
  fecha_uso DATETIME,
  PRIMARY KEY (idtoken),
  FOREIGN KEY (empleado_solicitante) REFERENCES empleado(idempleado),
  FOREIGN KEY (empleado_auditor) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Fichas de emergencia (triage)
CREATE TABLE fichas_emergencia (
  idficha INT(11) NOT NULL AUTO_INCREMENT,
  numero_ficha VARCHAR(20) UNIQUE,
  prioridad ENUM('ROJO','NARANJA','AMARILLO','VERDE','AZUL') DEFAULT 'VERDE',
  estado ENUM('ESPERA','EN_ATENCION','ALTA','HOSPITALIZADO','DERIVADO') DEFAULT 'ESPERA',
  motivo_breve VARCHAR(500),
  persona_idpersona INT(11),
  empleado_recepcion INT(11),
  fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (idficha),
  FOREIGN KEY (persona_idpersona) REFERENCES persona(idpersona),
  FOREIGN KEY (empleado_recepcion) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Atenciones de emergencia (formulario completo)
CREATE TABLE atenciones_emergencia (
  idatencion INT(11) NOT NULL AUTO_INCREMENT,
  numero_consulta VARCHAR(20) UNIQUE,
  motivo_consulta TEXT,
  enfermedad_actual TEXT,
  estado_general ENUM('BUENO','REGULAR','MALO','MUY_MALO'),
  piel_mucosas VARCHAR(500),
  conciencia ENUM('VIGIL','CONSCIENTE','ORIENTADO'),
  sopor ENUM('SUPERFICIAL','MEDIANO','PROFUNDO'),
  presion_arterial VARCHAR(20),
  frecuencia_cardiaca VARCHAR(20),
  frecuencia_respiratoria VARCHAR(20),
  temperatura FLOAT,
  glasgow_ocular TINYINT,
  glasgow_verbal TINYINT,
  glasgow_motor TINYINT,
  glasgow_total TINYINT,
  saturacion_o2 VARCHAR(10),
  peso FLOAT,
  talla FLOAT,
  diagnostico TEXT,
  tratamiento TEXT,
  destino ENUM('ALTA','OBSERVACION','HOSPITALIZACION','DERIVACION'),
  ficha_idficha INT(11) NOT NULL,
  empleado_medico INT(11),
  fecha_atencion DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (idatencion),
  FOREIGN KEY (ficha_idficha) REFERENCES fichas_emergencia(idficha),
  FOREIGN KEY (empleado_medico) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Examen físico segmentario (emergencias)
CREATE TABLE examenes_fisicos_emergencia (
  idexamen_seg INT(11) NOT NULL AUTO_INCREMENT,
  atencion_idatencion INT(11) NOT NULL,
  segmento ENUM('CABEZA_CUELLO','CORAZON','PULMONES','ABDOMEN','EXT_SUPERIORES','EXT_INFERIORES'),
  hallazgos TEXT,
  datos_estructurados JSON,
  PRIMARY KEY (idexamen_seg),
  FOREIGN KEY (atencion_idatencion) REFERENCES atenciones_emergencia(idatencion)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Horarios de médicos (agenda)
CREATE TABLE horarios_medico (
  idhorario INT(11) NOT NULL AUTO_INCREMENT,
  empleado_idempleado INT(11) NOT NULL,
  dia_semana TINYINT COMMENT '0=Lunes, 6=Domingo',
  hora_inicio TIME,
  hora_fin TIME,
  duracion_cita INT DEFAULT 30 COMMENT 'minutos',
  activo BOOLEAN DEFAULT TRUE,
  PRIMARY KEY (idhorario),
  FOREIGN KEY (empleado_idempleado) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Horarios de enfermería
CREATE TABLE horarios_enfermeria (
  idhorario_enf INT(11) NOT NULL AUTO_INCREMENT,
  empleado_idempleado INT(11) NOT NULL,
  fecha DATE,
  turno ENUM('MAÑANA','TARDE','NOCHE'),
  hora_inicio TIME,
  hora_fin TIME,
  tipo_asignacion ENUM('NORMAL','REEMPLAZO','DESCUENTO_SALARIO') DEFAULT 'NORMAL',
  observacion VARCHAR(500),
  PRIMARY KEY (idhorario_enf),
  FOREIGN KEY (empleado_idempleado) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Estado de cuenta del paciente
CREATE TABLE estado_cuenta (
  idestado_cuenta INT(11) NOT NULL AUTO_INCREMENT,
  admision_idadmision INT(11) NOT NULL UNIQUE,
  subtotal FLOAT DEFAULT 0,
  descuento_seguro FLOAT DEFAULT 0,
  porcentaje_cobertura FLOAT DEFAULT 0,
  total_pagar FLOAT DEFAULT 0,
  total_pagado FLOAT DEFAULT 0,
  saldo_pendiente FLOAT DEFAULT 0,
  estado ENUM('ABIERTA','CERRADA','FACTURADA') DEFAULT 'ABIERTA',
  fecha_cierre DATETIME,
  PRIMARY KEY (idestado_cuenta),
  FOREIGN KEY (admision_idadmision) REFERENCES admision(idadmision)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Cargos individuales del paciente
CREATE TABLE cargos_paciente (
  idcargo INT(11) NOT NULL AUTO_INCREMENT,
  estado_cuenta_id INT(11) NOT NULL,
  concepto VARCHAR(300),
  categoria ENUM('INTERNACION','MEDICAMENTO','CIRUGIA','LABORATORIO','RAYOSX','HONORARIO','OTRO'),
  cantidad FLOAT DEFAULT 1,
  precio_unitario FLOAT,
  total FLOAT,
  estado ENUM('PREVENTIVO','CONFIRMADO','CANCELADO') DEFAULT 'PREVENTIVO',
  referencia_id INT(11) COMMENT 'ID del registro que generó el cargo',
  referencia_tabla VARCHAR(100),
  fecha_cargo DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (idcargo),
  FOREIGN KEY (estado_cuenta_id) REFERENCES estado_cuenta(idestado_cuenta)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Pagos registrados
CREATE TABLE pagos (
  idpago INT(11) NOT NULL AUTO_INCREMENT,
  estado_cuenta_id INT(11) NOT NULL,
  monto FLOAT,
  metodo ENUM('EFECTIVO','TARJETA','TRANSFERENCIA','SEGURO'),
  fecha_pago DATETIME DEFAULT CURRENT_TIMESTAMP,
  empleado_caja INT(11),
  observacion VARCHAR(500),
  PRIMARY KEY (idpago),
  FOREIGN KEY (estado_cuenta_id) REFERENCES estado_cuenta(idestado_cuenta),
  FOREIGN KEY (empleado_caja) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Recetas médicas digitales
CREATE TABLE recetas (
  idreceta INT(11) NOT NULL AUTO_INCREMENT,
  numero_receta VARCHAR(20) UNIQUE,
  admision_idadmision INT(11),
  empleado_medico INT(11),
  fecha_receta DATETIME DEFAULT CURRENT_TIMESTAMP,
  estado ENUM('PENDIENTE','DESPACHADA','CANCELADA') DEFAULT 'PENDIENTE',
  PRIMARY KEY (idreceta),
  FOREIGN KEY (admision_idadmision) REFERENCES admision(idadmision),
  FOREIGN KEY (empleado_medico) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Detalle de receta
CREATE TABLE recetas_detalle (
  iddetalle_receta INT(11) NOT NULL AUTO_INCREMENT,
  receta_idreceta INT(11) NOT NULL,
  medicamento_idmedicamento INT(11) NOT NULL,
  cantidad INT,
  dosis VARCHAR(100),
  frecuencia VARCHAR(100),
  via VARCHAR(50),
  dias INT,
  PRIMARY KEY (iddetalle_receta),
  FOREIGN KEY (receta_idreceta) REFERENCES recetas(idreceta),
  FOREIGN KEY (medicamento_idmedicamento) REFERENCES medicamento(idmedicamento)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Dispensaciones de farmacia
CREATE TABLE dispensaciones (
  iddispensacion INT(11) NOT NULL AUTO_INCREMENT,
  receta_idreceta INT(11),
  lote_idlote INT(11),
  cantidad_dispensada INT,
  empleado_farmacia INT(11),
  fecha_dispensacion DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (iddispensacion),
  FOREIGN KEY (receta_idreceta) REFERENCES recetas(idreceta),
  FOREIGN KEY (lote_idlote) REFERENCES lote(idlote),
  FOREIGN KEY (empleado_farmacia) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Ventas rápidas (sin paciente registrado)
CREATE TABLE ventas_rapidas (
  idventa_rapida INT(11) NOT NULL AUTO_INCREMENT,
  nombre_cliente VARCHAR(200),
  ci_cliente VARCHAR(20),
  total FLOAT,
  empleado_idempleado INT(11),
  fecha_venta DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (idventa_rapida),
  FOREIGN KEY (empleado_idempleado) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Detalle de venta rápida
CREATE TABLE detalle_venta_rapida (
  iddetalle_vr INT(11) NOT NULL AUTO_INCREMENT,
  venta_rapida_id INT(11) NOT NULL,
  medicamento_idmedicamento INT(11) NOT NULL,
  lote_idlote INT(11),
  cantidad INT,
  precio_unitario FLOAT,
  subtotal FLOAT,
  PRIMARY KEY (iddetalle_vr),
  FOREIGN KEY (venta_rapida_id) REFERENCES ventas_rapidas(idventa_rapida),
  FOREIGN KEY (medicamento_idmedicamento) REFERENCES medicamento(idmedicamento)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Proveedores de farmacia
CREATE TABLE proveedores (
  idproveedor INT(11) NOT NULL AUTO_INCREMENT,
  nombre VARCHAR(200),
  contacto VARCHAR(200),
  telefono VARCHAR(45),
  email VARCHAR(100),
  direccion VARCHAR(500),
  activo BOOLEAN DEFAULT TRUE,
  PRIMARY KEY (idproveedor)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Pedidos de laboratorio
CREATE TABLE laboratorio_pedidos (
  idpedido_lab INT(11) NOT NULL AUTO_INCREMENT,
  tipo_pedido ENUM('MEDICO','EXTERNO') DEFAULT 'MEDICO',
  admision_idadmision INT(11),
  nombre_externo VARCHAR(200),
  ci_externo VARCHAR(20),
  descripcion TEXT,
  estado ENUM('PENDIENTE','EN_PROCESO','COMPLETADO','CANCELADO') DEFAULT 'PENDIENTE',
  empleado_solicitante INT(11),
  fecha_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (idpedido_lab),
  FOREIGN KEY (admision_idadmision) REFERENCES admision(idadmision),
  FOREIGN KEY (empleado_solicitante) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Resultados de laboratorio
CREATE TABLE laboratorio_resultados (
  idresultado_lab INT(11) NOT NULL AUTO_INCREMENT,
  pedido_idpedido INT(11) NOT NULL,
  archivo_resultado VARCHAR(500),
  observaciones TEXT,
  empleado_laboratorio INT(11),
  fecha_resultado DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (idresultado_lab),
  FOREIGN KEY (pedido_idpedido) REFERENCES laboratorio_pedidos(idpedido_lab),
  FOREIGN KEY (empleado_laboratorio) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Pedidos de rayos X
CREATE TABLE rayosx_pedidos (
  idpedido_rx INT(11) NOT NULL AUTO_INCREMENT,
  tipo_pedido ENUM('MEDICO','EXTERNO') DEFAULT 'MEDICO',
  admision_idadmision INT(11),
  nombre_externo VARCHAR(200),
  ci_externo VARCHAR(20),
  tipo_estudio VARCHAR(200) COMMENT 'Rayos X, Tomografía, Eco, etc.',
  descripcion TEXT,
  estado ENUM('PENDIENTE','EN_PROCESO','COMPLETADO','CANCELADO') DEFAULT 'PENDIENTE',
  empleado_solicitante INT(11),
  fecha_pedido DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (idpedido_rx),
  FOREIGN KEY (admision_idadmision) REFERENCES admision(idadmision),
  FOREIGN KEY (empleado_solicitante) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Resultados de rayos X (imágenes)
CREATE TABLE rayosx_resultados (
  idresultado_rx INT(11) NOT NULL AUTO_INCREMENT,
  pedido_idpedido INT(11) NOT NULL,
  imagen_resultado VARCHAR(500) COMMENT 'Ruta a imagen PNG/JPG',
  observaciones TEXT,
  empleado_rayosx INT(11),
  fecha_resultado DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (idresultado_rx),
  FOREIGN KEY (pedido_idpedido) REFERENCES rayosx_pedidos(idpedido_rx),
  FOREIGN KEY (empleado_rayosx) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Informe postoperatorio
CREATE TABLE postoperatorio (
  idpostoperatorio INT(11) NOT NULL AUTO_INCREMENT,
  descripcion_op_id INT(11) NOT NULL,
  estado_general ENUM('BUENO','REGULAR','MALO'),
  presion_arterial VARCHAR(20),
  frecuencia_cardiaca VARCHAR(20),
  temperatura FLOAT,
  escala_dolor TINYINT COMMENT '0-10',
  estado_herida ENUM('NORMAL','HEMATOMA','INFECCION','OTRO'),
  complicaciones TEXT,
  observaciones TEXT,
  empleado_medico INT(11),
  fecha_registro DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (idpostoperatorio),
  FOREIGN KEY (descripcion_op_id) REFERENCES descripcion_operacion(iddescripcion_operacion),
  FOREIGN KEY (empleado_medico) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Configuración de dashboard por usuario
CREATE TABLE dashboard_config (
  idconfig INT(11) NOT NULL AUTO_INCREMENT,
  empleado_idempleado INT(11) NOT NULL UNIQUE,
  tema ENUM('INSTITUCIONAL','AZUL_PROFESIONAL','VERDE_SALUD','AZUL_MEDICO') DEFAULT 'INSTITUCIONAL',
  modo_oscuro BOOLEAN DEFAULT FALSE,
  PRIMARY KEY (idconfig),
  FOREIGN KEY (empleado_idempleado) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Auditoría de documentos impresos
CREATE TABLE documentos_impresos (
  iddocumento INT(11) NOT NULL AUTO_INCREMENT,
  tipo_documento VARCHAR(100),
  referencia_id INT(11),
  empleado_idempleado INT(11),
  fecha_impresion DATETIME DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (iddocumento),
  FOREIGN KEY (empleado_idempleado) REFERENCES empleado(idempleado)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Detalle de orden médica (anamnesis/instrucciones)
CREATE TABLE orden_medica_detalle (
  iddetalle_om INT(11) NOT NULL AUTO_INCREMENT,
  orden_medica_idorden_medica INT(11) NOT NULL,
  evolucion TEXT,
  instrucciones TEXT,
  PRIMARY KEY (iddetalle_om),
  FOREIGN KEY (orden_medica_idorden_medica) REFERENCES orden_medica(idorden_medica)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;

-- Anamnesis detallada del interrogatorio
CREATE TABLE interrogatorio_detalle (
  idinterrogatorio_det INT(11) NOT NULL AUTO_INCREMENT,
  interrogatorio_idinterrogatorio INT(11) NOT NULL,
  sistema VARCHAR(100) COMMENT 'Respiratorio, Cardiovascular, etc.',
  descripcion TEXT,
  PRIMARY KEY (idinterrogatorio_det),
  FOREIGN KEY (interrogatorio_idinterrogatorio) REFERENCES interrogatorio(idinterrogatorio)
) ENGINE=InnoDB DEFAULT CHARSET=utf8;
```

---

# PARTE 4: PLAN MAESTRO DE DESARROLLO MODULAR

## ESTRUCTURA DE CARPETAS DEL PROYECTO

```
hospital_his/
├── index.php                    (login)
├── auth.php                     (procesar login/logout)
├── session.php                  (control sesiones)
├── database.php                 (conexión única)
│
├── includes/
│   ├── header.php
│   ├── sidebar.php
│   ├── footer.php
│   ├── funciones_generales.php
│   ├── pdf_functions.php
│   └── [modulo]_functions.php  (por módulo)
│
├── assets/
│   ├── css/
│   │   ├── temas.css            (4 temas + claro/oscuro)
│   │   └── estilos.css
│   ├── js/
│   │   └── app.js
│   └── img/
│       └── logo.png
│
├── dashboard/
│   ├── recepcion.php
│   ├── medico.php
│   ├── enfermeria.php
│   ├── emergencias.php
│   ├── farmacia.php
│   ├── caja.php
│   ├── admin.php
│   ├── laboratorio.php
│   └── rayosx.php
│
├── admin/
│   ├── usuarios.php
│   ├── instituciones.php
│   ├── salas.php
│   ├── sesiones.php
│   └── auditoria.php
│
├── recepcion/
│   ├── registro_rapido.php
│   ├── registro_completo.php
│   ├── buscar_paciente.php
│   ├── completar_registro.php
│   ├── agenda_medicos.php
│   ├── nueva_cita.php
│   └── pase_emergencia.php
│
├── emergencias/
│   ├── lista_triage.php
│   ├── atender.php
│   ├── examen_segmentario.php
│   └── historial.php
│
├── medico/
│   ├── admision_nueva.php
│   ├── asignar_cama.php
│   ├── interrogatorio.php
│   ├── examen_especialidad.php
│   ├── orden_medica.php
│   ├── solicitar_cirugia.php
│   ├── consentimiento.php
│   ├── descripcion_operacion.php
│   ├── postoperatorio.php
│   └── epicrisis.php
│
├── enfermeria/
│   ├── kardex.php
│   ├── notas_nueva.php
│   ├── historial_notas.php
│   └── horarios.php
│
├── farmacia/
│   ├── inventario.php
│   ├── recetas_pendientes.php
│   ├── venta_rapida.php
│   ├── proveedores.php
│   └── reportes.php
│
├── laboratorio/
│   ├── pedidos.php
│   ├── subir_resultado.php
│   └── registro_rapido.php
│
├── rayosx/
│   ├── pedidos.php
│   ├── subir_imagen.php
│   └── registro_rapido.php
│
├── caja/
│   ├── estado_cuenta.php
│   ├── registrar_pago.php
│   └── factura.php
│
├── reportes/
│   ├── generador.php
│   ├── por_medico.php
│   └── plantillas/
│       ├── admision.php
│       ├── interrogatorio.php
│       ├── orden_medica.php
│       ├── kardex.php
│       ├── notas_enfermeria.php
│       ├── consentimiento.php
│       ├── descripcion_operacion.php
│       ├── postoperatorio.php
│       ├── epicrisis.php
│       ├── estado_cuenta.php
│       └── factura.php
│
└── paciente/
    ├── seguimiento.php
    └── historial_completo.php
```

---

## ETAPAS DE DESARROLLO

### ETAPA 0 - FUNDAMENTOS (Semana 1)
```
MÓDULO 0.1: Login y autenticación
  Archivos: login.php, auth.php, session.php, database.php
  Tablas: empleado, sesiones_usuario, dashboard_config
  Roles: ADMIN, RECEPCION, MEDICO, ENFERMERIA, EMERGENCIA,
         FARMACIA, CAJA, LABORATORIO, RAYOSX
  Pruebas:
    ✓ Login con credenciales incorrectas → error
    ✓ Login exitoso → dashboard según rol
    ✓ Sesión expira en 30 min
    ✓ Sin login no se accede a páginas
    ✓ Sidebar muestra opciones según rol

MÓDULO 0.2: Configuración hospitalaria (Admin)
  Archivos: admin/instituciones.php, admin/salas.php, admin/usuarios.php
  Tablas: institucion, pabellon, sala, cama, tipo, marca
  Flujo:
    1. Crear empresas/seguros
    2. Crear pabellones → salas → camas
    3. Crear tipos y marcas de medicamentos
    4. Crear usuarios con roles
  Pruebas:
    ✓ CRUD instituciones funciona
    ✓ Camas cambian estado (DISPONIBLE/OCUPADA/MANTENIMIENTO)
    ✓ Usuario duplicado no se permite
    ✓ Contraseña visible con "ojito"
    ✓ Sesiones activas visibles y terminables
```

### ETAPA 1 - RECEPCIÓN (Semana 2)
```
MÓDULO 1.1: Registro de pacientes (2 modalidades)
  Archivos: recepcion/registro_rapido.php,
            recepcion/registro_completo.php,
            recepcion/completar_registro.php
  Tablas: persona (con nuevas columnas)
  Reglas:
    - Apellido casada: solo si CASADO/A o VIUDO/A
    - Menor de edad: campos padre/madre obligatorios
    - Código PAC-YYYY-NNN generado automáticamente
    - Registro básico: flag completado=FALSE
  Pruebas:
    ✓ Registro rápido: CI + nombre + celular
    ✓ Registro completo: todos los campos
    ✓ Apellido casada aparece/desaparece según estado civil
    ✓ Búsqueda por CI, nombre, apellido

MÓDULO 1.2: Sistema de citas médicas
  Archivos: recepcion/agenda_medicos.php, recepcion/nueva_cita.php
  Tablas: horarios_medico, cita_medica
  Reglas:
    - Médico configura horario (opcional)
    - Sin configuración: todo el horario disponible
    - Reserva mínima: nombre + celular
  Pruebas:
    ✓ Vista calendario por médico
    ✓ Reserva con paciente existente
    ✓ Reserva sin paciente (datos básicos)
    ✓ Estados: PENDIENTE → CONFIRMADA → ATENDIDA

MÓDULO 1.3: Pase a emergencias (Triage básico)
  Archivos: recepcion/pase_emergencia.php
  Tablas: fichas_emergencia
  Reglas:
    - Registro en máx. 2 minutos
    - Prioridad: ROJO/NARANJA/AMARILLO/VERDE/AZUL
    - Notificación automática a emergencias
  Pruebas:
    ✓ Ficha creada con estado ESPERA
    ✓ Emergencias ve la ficha en lista
    ✓ Prioridad asignada correctamente
```

### ETAPA 2 - ATENCIÓN MÉDICA (Semana 3)
```
MÓDULO 2.1: Emergencias completo
  Archivos: emergencias/lista_triage.php, emergencias/atender.php,
            emergencias/examen_segmentario.php
  Tablas: atenciones_emergencia, examenes_fisicos_emergencia
  Interfaz: 4 columnas (datos, anamnesis, examen físico, signos vitales)
  Alertas: FC > 100 → rojo, T° > 38 → naranja
  Glasgow: calculado automáticamente
  Examen segmentario: acordeones dinámicos (solo lo necesario)
  Destinos: ALTA / OBSERVACIÓN / HOSPITALIZACIÓN / DERIVACIÓN
  Pruebas:
    ✓ Lista ordenada por prioridad (ROJO primero)
    ✓ Alertas automáticas en signos vitales
    ✓ Glasgow calcula solo
    ✓ Hospitalización crea admisión automática
    ✓ Reporte generado con todos los datos

MÓDULO 2.2: Admisión e internación
  Archivos: medico/admision_nueva.php, medico/asignar_cama.php
  Tablas: admision, asignacion_cama, familia_responsable, estado_cuenta
  Formulario: 5 secciones (paciente, internación, entidades, familiar, admin)
  Reglas:
    - Menor de edad: campos padre/madre
    - Cama asignada → estado OCUPADA
    - Se crea estado_cuenta automáticamente
  Pruebas:
    ✓ Admisión desde emergencia vincula ficha
    ✓ Cama cambia a OCUPADA
    ✓ Familiar registrado correctamente
    ✓ Número de historia HCE-YYYY-NNN generado

MÓDULO 2.3: Interrogatorio médico
  Archivos: medico/interrogatorio.php, medico/examen_especialidad.php
  Tablas: interrogatorio, interrogatorio_detalle, examen
  Modos:
    - Modo básico (2 columnas, como sistema antiguo)
    - Modo completo (con anamnesis por sistemas)
    - Examen especialidad (opcional, solo si médico lo activa)
  Pruebas:
    ✓ Signos vitales completos guardados
    ✓ IMC calculado automáticamente
    ✓ Anamnesis por sistemas en acordeón
    ✓ Examen especialidad solo si se solicita
    ✓ PDF con formato 2 columnas
```

### ETAPA 3 - TRATAMIENTO (Semana 4)
```
MÓDULO 3.1: Órdenes médicas y Kardex
  Archivos: medico/orden_medica.php, enfermeria/kardex.php
  Tablas: orden_medica, orden_medica_detalle, kardex_de_enfermeria
  Kardex campos: Paciente, Edad, Fecha ingreso, Pieza/cama, Médico,
                 DX, Dieta, Alergia, Peso, Medicamentos (tabla),
                 Cuidados de enfermería
  Sistema tarjetas: 5 tarjetas base, expandible, habilitación individual
  Reglas:
    - Enfermería NO puede registrar sin orden médica activa
    - Solo tarjetas habilitadas se guardan
  Pruebas:
    ✓ Orden médica aparece en kardex (solo lectura)
    ✓ Tarjetas se habilitan/deshabilitan individualmente
    ✓ Hora de administración registrada automáticamente

MÓDULO 3.2: Farmacia completa
  Archivos: farmacia/inventario.php, farmacia/recetas_pendientes.php,
            farmacia/venta_rapida.php, farmacia/proveedores.php
  Tablas: medicamento, lote, recetas, recetas_detalle, dispensaciones,
          ventas_rapidas, detalle_venta_rapida, proveedores
  Alertas dashboard: stock crítico, próximos a vencer (30 días)
  Flujos:
    - Receta médica → despacho → cargo confirmado en cuenta
    - Venta rápida → datos mínimos → factura simple
    - Pedido interno (enfermería) → suma a cuenta paciente
  Pruebas:
    ✓ Lote controla fecha vencimiento
    ✓ Receta descuenta stock correctamente
    ✓ Venta rápida no requiere paciente registrado
    ✓ Cargo se confirma al despachar

MÓDULO 3.3: Notas de enfermería
  Archivos: enfermeria/notas_nueva.php, enfermeria/historial_notas.php
  Tablas: notas_enfermeria
  Formato: Referencia orden médica + Tratamientos aplicados + Observaciones
  Pruebas:
    ✓ Referencia a orden médica correcta
    ✓ Fecha/hora automáticas
    ✓ Historial cronológico
    ✓ Reporte imprimible con firma
```

### ETAPA 4 - PROCEDIMIENTOS ESPECIALES (Semana 5)
```
MÓDULO 4.1: Cirugía y quirófanos
  Archivos: medico/solicitar_cirugia.php, medico/consentimiento.php,
            medico/descripcion_operacion.php, medico/postoperatorio.php
  Tablas: quirofano, solicitud_quirofano, consentimiento,
          descripcion_operacion, postoperatorio, intervencionistas
  Flujo 4 pasos:
    1. Solicitud quirófano (agenda disponibilidad)
    2. Consentimiento informado (autogenerado con datos BD)
    3. Descripción de operación (pre/post diagnóstico, tiempos)
    4. Informe postoperatorio (24h después)
  Alerta: Panel médico en rojo hasta consentimiento firmado
  Pruebas:
    ✓ Agenda quirófanos muestra disponibilidad real
    ✓ Consentimiento se genera con datos reales
    ✓ Postoperatorio se puede llenar después
    ✓ Todo vinculado a admisión correctamente

MÓDULO 4.2: Epicrisis y alta médica
  Archivos: medico/epicrisis.php, medico/generar_alta.php
  Tablas: epicrisis, admision (cierre), estado_cuenta
  Datos automáticos: resumen de hospitalización, diagnósticos,
                     tratamientos aplicados, exámenes
  Proceso alta:
    1. Médico llena epicrisis
    2. Sistema verifica sin pendientes
    3. Estado cuenta → listo para facturar
    4. Admisión → cerrada
    5. Cama → DISPONIBLE automáticamente
  Pruebas:
    ✓ No se puede dar alta con pendientes
    ✓ Cama se libera automáticamente
    ✓ PDF epicrisis con formato formal
```

### ETAPA 5 - FACTURACIÓN Y REPORTES (Semana 6)
```
MÓDULO 5.1: Estado de cuenta en tiempo real
  Archivos: caja/estado_cuenta.php, caja/registrar_pago.php, caja/factura.php
  Tablas: estado_cuenta, cargos_paciente, pagos
  Cargos automáticos por:
    - Días de internación (al asignar cama)
    - Medicamentos (al despachar)
    - Cirugía (al confirmar quirófano)
    - Exámenes (preventivo → confirmado al subir resultado)
    - Honorarios médicos (configurable/variable)
  Descuentos: porcentaje según institución/seguro
  Pruebas:
    ✓ Cada acción genera cargo automático
    ✓ Descuento seguro aplica correctamente
    ✓ Pagos parciales registrados
    ✓ Factura con todos los datos

MÓDULO 5.2: Sistema de reportes e impresiones
  Archivos: reportes/generador.php, reportes/plantillas/
  14 documentos imprimibles con:
    - Logo hospital en encabezado
    - Datos completos del paciente
    - Fecha/hora de generación
    - Código único del documento
    - Espacio para firmas y sellos
    - Pie de página con datos del hospital
  Filtros: fechas, médico, tipo paciente, servicio, diagnóstico, estado
  Formatos: PDF (todos), Excel (reportes estadísticos)
  Pruebas:
    ✓ Cada documento genera PDF correcto
    ✓ Filtros funcionan correctamente
    ✓ Estadísticas calculan bien
```

### ETAPA 6 - DASHBOARDS Y ANALÍTICA (Semana 7)
```
MÓDULO 6.1: Dashboard por rol (9 dashboards)
  Recepción: pacientes hoy, citas programadas, camas disponibles, emergencias activas
  Médico: pacientes activos, pendientes revisión, cirugías programadas, alertas
  Enfermería: pacientes por sala, medicamentos pendientes, turno actual
  Emergencias: fichas activas por prioridad, alertas de regularización
  Farmacia: stock crítico, próximos a vencer, recetas pendientes, ventas hoy
  Caja: cuentas abiertas, pagos del día, facturas pendientes
  Laboratorio: pedidos pendientes, resultados subidos
  Rayos X: pedidos pendientes, imágenes subidas
  Admin: usuarios activos, sesiones, estadísticas generales

MÓDULO 6.2: Seguimiento completo del paciente
  Archivos: paciente/seguimiento.php, paciente/historial_completo.php
  Vista: timeline cronológico + resumen por área + documentos disponibles
  Pruebas:
    ✓ Timeline en orden cronológico
    ✓ Cada evento enlaza al documento original
    ✓ Estado actual preciso
```

### ETAPA 7 - SEGURIDAD Y FINALIZACIÓN (Semana 8)
```
MÓDULO 7.1: Administración completa
  Archivos: admin/usuarios.php, admin/sesiones.php, admin/auditoria.php
  Tablas: sesiones_usuario, auditoria_cambios, tokens_auditoria
  Funciones:
    - CRUD usuarios con roles
    - Ver/terminar sesiones activas
    - Contraseña con "ojito" (solo Admin)
    - Habilitar/deshabilitar usuarios
    - Log de cambios completo
  Pruebas:
    ✓ Usuarios duplicados no permitidos
    ✓ Sesiones terminables remotamente
    ✓ Auditoría registra todos los cambios

MÓDULO 7.2: Temas y configuración visual
  Archivos: configuracion/temas.php
  Tablas: dashboard_config
  4 temas: INSTITUCIONAL (vino), AZUL PROFESIONAL, VERDE SALUD, AZUL MÉDICO
  Cada tema: modo claro + modo oscuro
  Pruebas:
    ✓ Cambio de tema instantáneo
    ✓ Modo oscuro funciona
    ✓ Preferencias persisten por usuario
```

---

## MÓDULOS ESPECIALES (Laboratorio y Rayos X)

```
LABORATORIO:
  Archivos: laboratorio/pedidos.php, laboratorio/subir_resultado.php,
            laboratorio/registro_rapido.php
  Tablas: laboratorio_pedidos, laboratorio_resultados
  Flujos:
    - Pedido de médico → aparece en dashboard lab
    - Persona externa → registro rápido (nombre + CI)
    - Subir resultado (PDF/DOC) → confirma cargo en cuenta
  Dashboard: pedidos pendientes, resultados del día, estadísticas

RAYOS X:
  Archivos: rayosx/pedidos.php, rayosx/subir_imagen.php,
            rayosx/registro_rapido.php
  Tablas: rayosx_pedidos, rayosx_resultados
  Flujos:
    - Pedido de médico → aparece en dashboard RX
    - Persona externa → registro rápido (nombre + CI)
    - Subir imagen (PNG/JPG) → confirma cargo en cuenta
  Dashboard: pedidos pendientes, imágenes del día, estadísticas
```

---

## HORARIOS DE ENFERMERÍA

```
MÓDULO HORARIOS:
  Archivos: enfermeria/horarios.php (Admin gestiona)
  Tablas: horarios_enfermeria
  Turnos: MAÑANA (07:00-19:00), TARDE (13:00-01:00), NOCHE (19:00-07:00)
  Tipos de asignación:
    - NORMAL: turno regular
    - REEMPLAZO: cubre a otra enfermera (especificar a quién)
    - DESCUENTO_SALARIO: cambio con descuento
  Reglas:
    - Solo Admin puede gestionar horarios
    - Enfermera de turno aparece automáticamente en admisión
    - Cambios de turno quedan registrados con justificación
```

---

## CHECKLIST GENERAL DE PRUEBAS

### FLUJO COMPLETO 1: Paciente particular
```
1. Recepción: Registro completo paciente
2. Recepción: Crear cita médica
3. Médico: Interrogatorio
4. Médico: Órdenes médicas
5. Enfermería: Kardex (tarjetas)
6. Enfermería: Notas de enfermería
7. Médico: Epicrisis y alta
8. Caja: Factura final
9. Sistema: Imprimir todos los documentos
```

### FLUJO COMPLETO 2: Emergencia con hospitalización
```
1. Recepción: Pase rápido a emergencias (triage)
2. Emergencias: Atención inicial (4 columnas)
3. Emergencias: Examen segmentario (acordeones)
4. Emergencias: Decisión → HOSPITALIZACIÓN
5. Sistema: Admisión automática + asignación cama
6. Médico: Interrogatorio hospitalario
7. Médico: Solicitar quirófano
8. Médico: Consentimiento informado
9. Médico: Descripción operación
10. Médico: Postoperatorio
11. Médico: Epicrisis y alta
12. Caja: Estado de cuenta con descuento seguro
```

### FLUJO COMPLETO 3: Servicio externo rápido
```
1. Persona llega solo por Rayos X
2. RX: Registro rápido (nombre + CI)
3. RX: Subir imagen resultado
4. Caja: Cobro directo
5. Farmacia: Venta rápida (si necesita medicamento)
```

---

## PALETA DE COLORES Y ESTILOS

```
TEMA INSTITUCIONAL (predeterminado):
  Claro:  Primario #6A273A | Fondo #F8F9FA | Tarjetas #FFFFFF
  Oscuro: Primario #A8475A | Fondo #121212 | Tarjetas #1E1E1E

TEMA AZUL PROFESIONAL:
  Claro:  Primario #2C3E50 | Secundario #3498DB
  Oscuro: Primario #3498DB | Secundario #2C3E50

TEMA VERDE SALUD:
  Claro:  Primario #1B5E20 | Secundario #4CAF50
  Oscuro: Primario #4CAF50 | Secundario #1B5E20

TEMA AZUL MÉDICO:
  Claro:  Primario #1565C0 | Secundario #42A5F5
  Oscuro: Primario #42A5F5 | Secundario #1565C0

GRID FORMULARIOS:
  Desktop (>1024px): 3 columnas
  Tablet (768-1024px): 2 columnas
  Móvil (<768px): 1 columna

HEADER: Logo | Título | Sol/Luna | Temas | Búsqueda | Avatar | Salir
SIDEBAR: Fijo en desktop, drawer en móvil
TARJETAS MÉTRICAS: 4 col (desktop) | 2 col (tablet) | 1 col (móvil)
```

---

## ORDEN DE IMPLEMENTACIÓN (REGLA DE ORO)

```
SEMANA 1: BD refactorizada + Login + Admin básico
SEMANA 2: Registro pacientes + Citas + Pase emergencias
SEMANA 3: Emergencias completo + Admisión + Interrogatorio
SEMANA 4: Órdenes médicas + Kardex + Farmacia + Notas enfermería
SEMANA 5: Cirugía + Postoperatorio + Epicrisis + Alta
SEMANA 6: Estado de cuenta + Facturación + Reportes + PDF
SEMANA 7: Dashboards por rol + Seguimiento paciente + Lab + RX
SEMANA 8: Admin completo + Temas + Testing + Ajustes finales

REGLA: Cada semana se prueba completamente antes de avanzar.
       Si un módulo depende de otro, primero el módulo base.
       La BD refactorizada es el primer paso de todo.
```
