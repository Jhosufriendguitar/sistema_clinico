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
        Schema::create('interrogatorios', function (Blueprint $table) {
            $table->id();
            $table->foreignId('admision_id')->constrained('admisiones');
            $table->float('peso')->nullable();
            $table->float('talla')->nullable();
            $table->float('imc')->nullable();
            $table->float('temperatura_axial')->nullable();
            $table->float('temperatura_rectal')->nullable();
            $table->string('presion_arterial', 20)->nullable();
            $table->integer('frecuencia_cardiaca')->nullable();
            $table->integer('frecuencia_respiratoria')->nullable();
            $table->integer('pulso')->nullable();
            $table->text('diagnostico_ingreso')->nullable();
            $table->text('anamnesis_detalle')->nullable();
            $table->timestamps();
        });

        Schema::create('ordenes_medicas', function (Blueprint $table) {
            $table->id();
            $table->foreignId('admision_id')->constrained('admisiones');
            $table->foreignId('medico_id')->constrained('empleados');
            $table->text('evolucion')->nullable();
            $table->text('instrucciones')->nullable();
            $table->timestamp('fecha_orden')->useCurrent();
            $table->timestamps();
        });

        Schema::create('kardex_enfermeria', function (Blueprint $table) {
            $table->id();
            $table->foreignId('admision_id')->constrained('admisiones');
            $table->text('alergias')->nullable();
            $table->text('dieta')->nullable();
            $table->timestamps();
        });

        Schema::create('notas_enfermeria', function (Blueprint $table) {
            $table->id();
            $table->foreignId('kardex_id')->constrained('kardex_enfermeria');
            $table->foreignId('enfermera_id')->constrained('empleados');
            $table->time('hora')->nullable();
            $table->text('tratamiento')->nullable();
            $table->text('observaciones')->nullable();
            $table->boolean('habilitada')->default(true);
            $table->timestamp('fecha_registro')->useCurrent();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('notas_enfermeria');
        Schema::dropIfExists('kardex_enfermeria');
        Schema::dropIfExists('ordenes_medicas');
        Schema::dropIfExists('interrogatorios');
    }
};
