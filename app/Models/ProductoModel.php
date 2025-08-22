<?php
namespace App\Models;

use CodeIgniter\Model;

class ProductoModel extends Model
{
    protected $table      = 'productos';
    protected $primaryKey = 'productoId';
    protected $useAutoIncrement = true;

    protected $allowedFields = [
        'nombre',
        'descripcion',
        'precio',
        'stock',
        'categoriaId',
        'marcaId',
        'activo'
    ];

    protected $returnType = 'array';
}

?>