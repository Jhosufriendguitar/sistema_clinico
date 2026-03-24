<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Persona;
use App\Models\Empleado;
use Illuminate\Support\Facades\Hash;

class AdminSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        // 1. Create a Persona for the Admin
        $persona = Persona::create([
            'ci' => '1234567',
            'nombre' => 'Admin',
            'apellido_paterno' => 'Sistema',
            'apellido_materno' => 'Oruro',
            'sexo' => 'Masculino',
            'tipo_registro' => 'COMPLETO'
        ]);

        // 2. Create the Empleado (User)
        Empleado::create([
            'persona_id' => $persona->id,
            'usuario' => 'admin',
            'password' => Hash::make('admin123'),
            'rol' => 'ADMIN',
            'activo' => true
        ]);
    }
}
