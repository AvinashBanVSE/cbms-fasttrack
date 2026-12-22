<?php

use Illuminate\Support\Facades\Artisan;

Artisan::command('foundation:status', function (): void {
    $this->info('CBMS Foundation API bootstrap is ready.');
})->purpose('Verify the foundation application boots without exposing business endpoints');
