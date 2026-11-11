<?php

use Illuminate\Http\Request;
use App\Http\Controllers\AssistantController;
use Illuminate\Support\Facades\Route;

Route::post('/assistant', AssistantController::class)
    ->middleware('throttle:assistant')
    ->name('assistant.ask');
    

Route::get('/ping', function (Request $request) {
    Log::info('Ping received', [
        'origin' => $request->header('Origin'),
        'host' => $request->getHost(),
    ]);

    return response()->json([
        'ok' => true,
        'time' => now()->toIso8601String(),
    ]);
});
