<?php

namespace Tests\Feature;

use Tests\TestCase;

class FoundationBootstrapTest extends TestCase
{
    public function test_unknown_api_paths_return_safe_json_not_found_response(): void
    {
        $response = $this->getJson('/api/v1/not-a-real-resource');

        $response->assertNotFound()
            ->assertJsonStructure(['message']);
    }

    public function test_unknown_paths_return_json_without_debug_details(): void
    {
        config(['app.debug' => false]);
        $response = $this->get('/api/v1/missing');
        $response->assertNotFound()
            ->assertHeader('Content-Type', 'application/json')
            ->assertJsonMissingPath('exception')
            ->assertJsonMissingPath('trace')
            ->assertJsonMissingPath('file');
    }

    public function test_management_account_and_business_routes_are_not_exposed(): void
    {
        foreach (['/admin', '/accounts', '/businesses'] as $path) {
            $this->getJson($path)->assertNotFound();
        }
    }
}
