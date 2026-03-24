<?php

use Illuminate\Database\Migrations\Migration;
use Illuminate\Database\Schema\Blueprint;
use Illuminate\Support\Facades\Schema;

return new class extends Migration
{
    /**
     * Run the migrations.
     */
    public function up(): void
    {
        Schema::create('admisiones', function (Blueprint $table) {
            $table->id();
            $table->foreignId('paciente_id')->constrained('personas');
            $table->foreignId('medico_id')->constrained('empleados');
            $table->foreignId('institucion_id')->nullable()->constrained('instituciones');
            $table->dateTime('fecha_ingreso');
            $table->dateTime('fecha_alta')->nullable();
            $table->foreignId('cama_id')->nullable()->constrained('camas');
            $table->text('motivo_ingreso')->nullable();
            $table->enum('estado', ['ACTIVA', 'ALTA', 'CANCELADA'])->default('ACTIVA');
            $table->timestamps();
        });

        Schema::create('estado_cuenta', function (Blueprint $table) {
            $table->id();
            $table->foreignId('admision_id')->constrained('admisiones');
            $table->decimal('subtotal', 10, 2)->default(0.00);
            $table->decimal('descuento_seguro', 10, 2)->default(0.00);
            $table->decimal('total_final', 10, 2)->default(0.00);
            $table->decimal('pagado', 10, 2)->default(0.00);
            $table->enum('estado', ['ABIERTO', 'CERRADO', 'FACTURADO'])->default('ABIERTO');
            $table->timestamps();
        });

        Schema::create('cargos_paciente', function (Blueprint $table) {
            $table->id();
            $table->foreignId('estado_cuenta_id')->constrained('estado_cuenta');
            $table->string('concepto', 255);
            $table->decimal('monto', 10, 2);
            $table->enum('categoria', ['CAMA', 'MEDICAMENTO', 'CIRUGIA', 'EXAMEN', 'HONORARIO', 'OTROS']);
            $table->timestamp('fecha_cargo')->useCurrent();
            $table->unsignedBigInteger('referencia_id')->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('cargos_paciente');
        Schema::dropIfExists('estado_cuenta');
        Schema::dropIfExists('admisiones');
    }
};
