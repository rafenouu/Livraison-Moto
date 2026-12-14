<?php
$pdo = new PDO('mysql:host=localhost;dbname=livraison_moto;charset=utf8mb4', 'root', '');
Flight::set('db', $pdo);