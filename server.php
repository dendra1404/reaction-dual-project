<?php

require __DIR__ . '/vendor/autoload.php';

use Dotenv\Dotenv;
use Ratchet\Http\HttpServer;
use Ratchet\Server\IoServer;
use Ratchet\WebSocket\WsServer;
use React\EventLoop\Loop;
use React\Socket\SocketServer;
use ReactionDuel\Database;
use ReactionDuel\GameServer;

if (file_exists(__DIR__ . '/.env')) {
    Dotenv::createImmutable(__DIR__)->safeLoad();
}

$host = $_ENV['WS_HOST'] ?? '0.0.0.0';
$port = (int)($_ENV['WS_PORT'] ?? 8080);

$config = [
    'rounds_per_match' => (int)($_ENV['ROUNDS_PER_MATCH'] ?? 5),
    'min_delay_ms' => (int)($_ENV['MIN_DELAY_MS'] ?? 1500),
    'max_delay_ms' => (int)($_ENV['MAX_DELAY_MS'] ?? 4500),
];

$loop = Loop::get();
$database = new Database();
$gameServer = new GameServer($database, $config, $loop);

$socket = new SocketServer($host . ':' . $port, [], $loop);
$server = new IoServer(
    new HttpServer(new WsServer($gameServer)),
    $socket,
    $loop
);

echo "Reaction Duel WebSocket server running on ws://{$host}:{$port}\n";
$server->run();
