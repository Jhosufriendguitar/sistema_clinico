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
        Schema::create('instituciones', function (Blueprint $table) {
            $table->id();
            $table->string('nombre', 200);
            $table->float('cobertura_porcentaje')->default(0);
            $table->string('contacto', 100)->nullable();
            $table->timestamps();
        });

        Schema::create('pabellones', function (Blueprint $table) {
            $table->id();
            $table->string('nombre', 100);
            $table->timestamps();
        });

        Schema::create('salas', function (Blueprint $table) {
            $table->id();
            $table->foreignId('pabellon_id')->constrained('pabellones');
            $table->string('item_sala', 100);
            $table->timestamps();
        });

        Schema::create('camas', function (Blueprint $table) {
            $table->id();
            $table->foreignId('sala_id')->constrained('salas');
            $table->string('numero_cama', 20);
            $table->decimal('precio_dia', 10, 2)->default(0.00);
            $table->enum('estado', ['DISPONIBLE', 'OCUPADA', 'MANTENIMIENTO'])->default('DISPONIBLE');
            $table->timestamps();
        });
    }

    /**
     * Reverse the migrations.
     */
    public function down(): void
    {
        Schema::dropIfExists('camas');
        Schema::dropIfExists('salas');
        Schema::dropIfExists('pabellones');
        Schema::dropIfExists('instituciones');
    }
};
