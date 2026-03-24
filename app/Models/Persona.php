<?php

namespace App\Models;

use Illuminate\Database\Eloquent\Model;
use Illuminate\Database\Eloquent\Factories\HasFactory;

class Persona extends Model
{
    use HasFactory;

    protected $table = 'personas';

    protected $fillable = [
        'ci', 'nombre', 'apellido_paterno', 'apellido_materno', 'apellido_casada',
        'nombre_padre', 'nombre_madre', 'fecha_nacimiento', 'sexo',
        'estado_civil', 'profesion', 'direccion', 'celular',
        'tipo_registro', 'codigo_paciente'
    ];

    public function empleados()
    {
        return $this->hasMany(Empleado::class);
    }
}
