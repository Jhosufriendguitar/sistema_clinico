<?php

namespace App\Http\Controllers\Admin;

use App\Http\Controllers\Controller;
use App\Models\Empleado;
use App\Models\Persona;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\DB;

class UsuarioController extends Controller
{
    public function index(Request $request)
    {
        $query = Empleado::with('persona');

        if ($request->has('search')) {
            $search = $request->search;
            $query->where(function($q) use ($search) {
                $q->whereHas('persona', function ($sq) use ($search) {
                    $sq->where('nombre', 'like', "%$search%")
                      ->orWhere('apellido_paterno', 'like', "%$search%")
                      ->orWhere('ci', 'like', "%$search%");
                })->orWhere('usuario', 'like', "%$search%");
            });
        }

        $usuarios = $query->paginate(10);
        return view('admin.usuarios.index', compact('usuarios'));
    }

    public function create()
    {
        return view('admin.usuarios.create');
    }

    public function store(Request $request)
    {
        $request->validate([
            'ci' => 'required|unique:personas,ci',
            'nombre' => 'required|string|max:100',
            'apellido_paterno' => 'required|string|max:100',
            'usuario' => 'required|unique:empleados,usuario',
            'password' => 'required|min:6',
            'rol' => 'required'
        ]);

        try {
            DB::beginTransaction();

            $persona = Persona::create($request->only([
                'ci', 'nombre', 'apellido_paterno', 'apellido_materno', 'sexo'
            ]));

            $persona->empleados()->create([
                'usuario' => $request->usuario,
                'password' => Hash::make($request->password),
                'rol' => $request->rol,
                'activo' => true
            ]);

            DB::commit();
            return redirect()->route('usuarios.index')->with('success', 'Usuario creado correctamente.');
        } catch (\Exception $e) {
            DB::rollBack();
            return back()->withErrors(['error' => 'Error al crear usuario: ' . $e->getMessage()])->withInput();
        }
    }

    public function edit($id)
    {
        $usuario = Empleado::with('persona')->findOrFail($id);
        return view('admin.usuarios.edit', compact('usuario'));
    }

    public function update(Request $request, $id)
    {
        $usuario = Empleado::findOrFail($id);
        $request->validate([
            'ci' => 'required|unique:personas,ci,' . $usuario->persona_id,
            'nombre' => 'required|string|max:100',
            'usuario' => 'required|unique:empleados,usuario,' . $id,
            'rol' => 'required'
        ]);

        DB::transaction(function () use ($request, $usuario) {
            $usuario->persona->update($request->only([
                'ci', 'nombre', 'apellido_paterno', 'apellido_materno', 'sexo'
            ]));

            $usuario->update([
                'usuario' => $request->usuario,
                'rol' => $request->rol,
                'activo' => $request->has('activo')
            ]);

            if ($request->filled('password')) {
                $usuario->update(['password' => Hash::make($request->password)]);
            }
        });

        return redirect()->route('usuarios.index')->with('success', 'Usuario actualizado correctamente.');
    }

    public function destroy($id)
    {
        $usuario = Empleado::findOrFail($id);
        $usuario->update(['activo' => false]);
        return redirect()->route('usuarios.index')->with('success', 'Usuario desactivado.');
    }
}
