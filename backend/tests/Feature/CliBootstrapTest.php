<?php

namespace Tests\Feature;

use Illuminate\Foundation\Application;
use Tests\TestCase;

class CliBootstrapTest extends TestCase
{
    public function test_application_can_boot(): void
    {
        $this->assertSame('13.', substr(Application::VERSION, 0, 3));
        $this->artisan('foundation:status')
            ->expectsOutput('CBMS Foundation API bootstrap is ready.')
            ->assertExitCode(0);
    }
}
