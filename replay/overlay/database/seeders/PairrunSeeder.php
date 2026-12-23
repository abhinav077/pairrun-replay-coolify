<?php

namespace Database\Seeders;

use Illuminate\Database\Seeder;
use Illuminate\Support\Facades\DB;

/** Makes what the app's own seeders leave random or unfinished the same on every run. */
class PairrunSeeder extends Seeder
{
    public function run(): void
    {
        DB::table('teams')->update(['show_boarding' => false]);
        DB::table('environments')->where('id', 1)->update(['uuid' => 'pairrun-environment']);
    }
}
