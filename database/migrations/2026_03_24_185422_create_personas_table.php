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
        Schema::create('personas', function (Blueprint $table) {
            $table->id();
            $table->string('ci', 20)->unique();
            $table->string('nombre', 100);
            $table->string('apellido_paterno', 100);
            $table->string('apellido_materno', 100)->nullable();
            $table->string('apellido_casada', 100)->nullable();
            $table->string('nombre_padre', 200)->nullable();
            $table->string('nombre_madre', 200)->nullable();
            $table->date('fecha_nacimiento')->nullable();
            $table->enum('sexo', ['Masculino', 'Femenino', 'Otro'])->nullable();
            $table->enum('estado_civil', ['Soltero', 'Casado', 'Viudo', 'Divorciado'])->default('Soltero');
            $table->string('profesion', 100)->nullable();
            $table->text('direccion')->nullable();
            $table->string('celular', 20)->nullable();
            $table->enum('tipo_registro', ['BASICO', 'COMPLETO'])->default('BASICO');
            $table->string('codigo_paciente', 20)->unique()->nullable();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('personas');
    }
};
