<?php

require_once __DIR__ . '/../vendor/autoload.php';

use Exercises\VectorDinamico;

echo "=== Prueba: Vector Dinámico ===\n\n";

// Crear vector (capacidad inicial = 2)
$vector = new VectorDinamico();
echo "Vector creado con capacidad inicial: " . $vector->getCapacidad() . "\n\n";

// Agregar elementos (primeros 2 caben sin redimensionar)
echo "1. Agregando elementos (1 y 2)...\n";
$vector->agregar(1);
$vector->agregar(2);
$vector->mostrar();
echo "Longitud: {$vector->getLongitud()}, Capacidad: {$vector->getCapacidad()}\n\n";

// Agregar tercer elemento (dispara redimensionamiento)
echo "2. Agregando elemento 3 (dispara redimensionamiento)...\n";
$vector->agregar(3);
$vector->mostrar();
echo "Longitud: {$vector->getLongitud()}, Capacidad: {$vector->getCapacidad()}\n";
echo "✓ Capacidad aumentó automáticamente a " . $vector->getCapacidad() . "\n\n";

// Agregar más elementos
echo "3. Agregando elemento 4...\n";
$vector->agregar(4);
$vector->mostrar();
echo "Longitud: {$vector->getLongitud()}, Capacidad: {$vector->getCapacidad()}\n\n";

// Agregar quinto elemento (dispara otro redimensionamiento)
echo "4. Agregando elemento 5 (dispara redimensionamiento)...\n";
$vector->agregar(5);
$vector->mostrar();
echo "Longitud: {$vector->getLongitud()}, Capacidad: {$vector->getCapacidad()}\n";
echo "✓ Capacidad aumentó automáticamente a " . $vector->getCapacidad() . "\n\n";

// Agregar varios elementos más
echo "5. Agregando varios elementos más...\n";
for ($i = 6; $i <= 10; $i++) {
    $vector->agregar($i);
}
$vector->mostrar();
echo "Longitud: {$vector->getLongitud()}, Capacidad: {$vector->getCapacidad()}\n\n";

// Acceder por índice
echo "6. Accediendo a elementos por índice...\n";
echo "Elemento en índice 0: " . $vector->obtener(0) . "\n";
echo "Elemento en índice 4: " . $vector->obtener(4) . "\n";
echo "Elemento en índice 9: " . $vector->obtener(9) . "\n\n";

// Probar manejo de errores
echo "7. Probando manejo de errores...\n";
try {
    echo "Intentando acceder a índice 20...\n";
    $vector->obtener(20);
} catch (OutOfRangeException $e) {
    echo "✓ Error capturado: " . $e->getMessage() . "\n";
}

echo "\n✅ Prueba completada\n";
