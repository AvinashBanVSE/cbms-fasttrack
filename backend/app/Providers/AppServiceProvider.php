<?php

namespace App\Providers;

use Illuminate\Support\ServiceProvider;

class AppServiceProvider extends ServiceProvider
{
    /**
     * Register application services.
     */
    public function register(): void
    {
        // Foundation services will be added only from approved requirements.
    }

    /**
     * Bootstrap application services.
     */
    public function boot(): void
    {
        // No business, account, or management behavior is exposed in GF-01A.
    }
}
