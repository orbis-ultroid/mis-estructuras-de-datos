<?php

require_once __DIR__ . '/../vendor/autoload.php';

use Exercises\VectorFijo;

echo "=== Prueba: Vector Fijo ===\n\n";

// Crear vector con capacidad 3
$vector = new VectorFijo(3);

// Agregar elementos
echo "1. Agregando elementos...\n";
$vector->agregar(10);
$vector->agregar(20);
$vector->agregar(30);
$vector->mostrar();
echo "Longitud: " . $vector->getLongitud() . "\n\n";

// Intentar agregar cuando está lleno
echo "2. Intentando agregar cuando está lleno...\n";
$vector->agregar(40); // Debe mostrar error
echo "\n";

// Obtener elementos por índice
echo "3. Accediendo a elementos por índice...\n";
echo "Elemento en índice 0: " . $vector->obtener(0) . "\n";
echo "Elemento en índice 1: " . $vector->obtener(1) . "\n";
echo "Elemento en índice 2: " . $vector->obtener(2) . "\n\n";

// Intentar acceder a índice inválido
echo "4. Probando manejo de errores...\n";
try {
    echo "Intentando acceder a índice 5...\n";
    $vector->obtener(5);
} catch (OutOfRangeException $e) {
    echo "✓ Error capturado: " . $e->getMessage() . "\n";
}

echo "\n✅ Prueba completada\n";
