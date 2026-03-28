{
  "tests": [
    {
      "name": "Ejercicio 1: Vector Fijo",
      "setup": "composer install --no-interaction --prefer-dist --optimize-autoloader",
      "run": "./vendor/bin/phpunit tests/VectorFijoTest.php --testdox",
      "input": "",
      "output": "",
      "comparison": "included",
      "timeout": 10,
      "points": 30
    },
    {
      "name": "Ejercicio 2: Vector Dinámico",
      "setup": "",
      "run": "./vendor/bin/phpunit tests/VectorDinamicoTest.php --testdox",
      "input": "",
      "output": "",
      "comparison": "included",
      "timeout": 10,
      "points": 40
    },
    {
      "name": "Ejercicio 3: Lista Enlazada",
      "setup": "",
      "run": "./vendor/bin/phpunit tests/ListaEnlazadaTest.php --testdox",
      "input": "",
      "output": "",
      "comparison": "included",
      "timeout": 10,
      "points": 40
    },
    {
      "name": "Ejercicio 4: Cola (Queue)",
      "setup": "",
      "run": "./vendor/bin/phpunit tests/ColaTest.php --testdox",
      "input": "",
      "output": "",
      "comparison": "included",
      "timeout": 10,
      "points": 40
    },
    {
      "name": "Ejercicio 5: Estructuras SPL",
      "setup": "",
      "run": "./vendor/bin/phpunit tests/SplDataStructuresTest.php --testdox",
      "input": "",
      "output": "",
      "comparison": "included",
      "timeout": 10,
      "points": 50
    }
  ]
}
