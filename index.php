<?php
require 'vendor/autoload.php';
require 'config/db.php';

Flight::route('GET /', function () {
    echo 'Accueil OK';
});

Flight::route('GET /test-db', function () {
    $db = Flight::get('db');
    $row = $db->query('SELECT 1 AS ok')->fetch();
    echo 'DB OK : ' . $row['ok'];
});

Flight::start();