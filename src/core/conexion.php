<?php

// Carga la configuracion de credenciales (fuera del documentroot public)
$config = require __DIR__ . '/../../config/database.php';

// Crea la conexion
$conexion = new mysqli($config['host'], $config['user'], $config['pass'], $config['dbname']);

// Verifica que la conexion no falle
if ($conexion->connect_error) {

    die("Error de conexión: " . $conexion->connect_error);

}

?>
