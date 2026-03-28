<?php

require_once __DIR__ . '/../vendor/autoload.php';

use Exercises\Cola;

echo "=== Prueba: Cola (FIFO) ===\n\n";

// Crear cola vacía
$cola = new Cola();
echo "Cola creada (vacía)\n";
echo "Longitud: " . $cola->getLongitud() . "\n";
echo "¿Está vacía? " . ($cola->estaVacia() ? "Sí" : "No") . "\n\n";

// Encolar elementos
echo "1. Encolando elementos (100, 200, 300)...\n";
$cola->encolar(100);
$cola->encolar(200);
$cola->encolar(300);
$cola->mostrar();
echo "Longitud: " . $cola->getLongitud() . "\n";
echo "Frente: " . $cola->frente() . "\n\n";

// Encolar más elementos
echo "2. Encolando 400 y 500...\n";
$cola->encolar(400);
$cola->encolar(500);
$cola->mostrar();
echo "Longitud: " . $cola->getLongitud() . "\n\n";

// Desencolar
echo "3. Desencolando elementos...\n";
echo "Desencolado: " . $cola->desencolar() . "\n";
$cola->mostrar();
echo "Longitud: " . $cola->getLongitud() . "\n";
echo "Nuevo frente: " . $cola->frente() . "\n\n";

// Desencolar varios
echo "4. Desencolando dos más...\n";
echo "Desencolado: " . $cola->desencolar() . "\n";
echo "Desencolado: " . $cola->desencolar() . "\n";
$cola->mostrar();
echo "Longitud: " . $cola->getLongitud() . "\n\n";

// Intercalar operaciones
echo "5. Intercalando operaciones...\n";
$cola->encolar(600);
echo "Encolado: 600\n";
$cola->mostrar();
echo "Desencolado: " . $cola->desencolar() . "\n";
$cola->mostrar();
echo "Longitud: " . $cola->getLongitud() . "\n\n";

// Vaciar completamente
echo "6. Vaciando la cola...\n";
while (!$cola->estaVacia()) {
    echo "Desencolado: " . $cola->desencolar() . "\n";
}
$cola->mostrar();
echo "¿Está vacía? " . ($cola->estaVacia() ? "Sí" : "No") . "\n\n";

// Probar error
echo "7. Probando manejo de errores...\n";
try {
    echo "Intentando desencolar de cola vacía...\n";
    $cola->desencolar();
} catch (OutOfRangeException $e) {
    echo "✓ Error capturado: " . $e->getMessage() . "\n";
}

// Probar error en frente()
try {
    echo "Intentando ver frente de cola vacía...\n";
    $cola->frente();
} catch (OutOfRangeException $e) {
    echo "✓ Error capturado: " . $e->getMessage() . "\n";
}

echo "\n✅ Prueba completada\n";
