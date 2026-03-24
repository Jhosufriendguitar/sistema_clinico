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
        Schema::create('empleados', function (Blueprint $table) {
            $table->id();
            $table->foreignId('persona_id')->constrained('personas');
            $table->string('usuario', 50)->unique();
            $table->string('password');
            $table->enum('rol', ['ADMIN', 'RECEPCION', 'MEDICO', 'ENFERMERIA', 'EMERGENCIA', 'FARMACIA', 'CAJA', 'LABORATORIO', 'RAYOSX']);
            $table->boolean('activo')->default(true);
            $table->rememberToken();
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('empleados');
    }
};
