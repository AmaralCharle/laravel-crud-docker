<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use App\Models\Categoria;

class CategoriaSeeder extends Seeder
{
    /**
     * Run the database seeds.
     */
    public function run(): void
    {
        $categorias = [
            ['nome' => 'Tecnologia', 'descricao' => 'Produtos e artigos sobre tecnologia.'],
            ['nome' => 'Esportes', 'descricao' => 'Notícias e equipamentos esportivos.'],
            ['nome' => 'Alimentos', 'descricao' => 'Receitas, restaurantes e comidas.'],
        ];

        foreach ($categorias as $cat) {
            Categoria::updateOrCreate(['nome' => $cat['nome']], $cat);
        }
    }
}
