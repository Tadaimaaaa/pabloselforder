<?php

namespace Database\Seeders;

use Illuminate\Database\Console\Seeds\WithoutModelEvents;
use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

class DatabaseSeeder extends Seeder
{
    use WithoutModelEvents;

    /**
     * Seed the application's database.
     */
    public function run(): void
    {
        // Hanya isi data awal jika database masih kosong agar pesanan tidak pernah terhapus saat restart/redeploy
        if (DB::table('categories')->count() === 0) {
            $this->call([
                KopiPabloSeeder::class,
            ]);
        }
    }
}
