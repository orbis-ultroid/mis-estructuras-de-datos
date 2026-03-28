<?php
// Lista blanca de tests permitidos (evita path traversal)
$testsPermitidos = [
    'vector-fijo'     => 'test-vector-fijo.php',
    'vector-dinamico' => 'test-vector-dinamico.php',
    'lista-enlazada'  => 'test-lista-enlazada.php',
    'cola'            => 'test-cola.php',
];

$titulos = [
    'vector-fijo'     => 'Ejercicio 1 — Vector Fijo',
    'vector-dinamico' => 'Ejercicio 2 — Vector Dinámico',
    'lista-enlazada'  => 'Ejercicio 3 — Lista Enlazada',
    'cola'            => 'Ejercicio 4 — Cola (FIFO)',
];

$test = $_GET['test'] ?? '';

if (!array_key_exists($test, $testsPermitidos)) {
    http_response_code(400);
    $error = "Test no válido. Selecciona uno de la lista.";
}

$titulo    = $titulos[$test] ?? '';
$resultado = '';

if (!isset($error)) {
    $projectRoot = dirname(__DIR__);
    $archivo     = $projectRoot . '/exercises/' . $testsPermitidos[$test];

    if (!file_exists($archivo)) {
        $error = "El archivo de test '{$testsPermitidos[$test]}' no existe aún. ¡Crea tu ejercicio primero!";
    } else {
        // Ejecutar el test de forma aislada capturando stdout y stderr
        // XDEBUG_MODE=off evita el ruido de conexión al cliente de depuración
        $cmd     = 'XDEBUG_MODE=off php ' . escapeshellarg($archivo) . ' 2>&1';
        $resultado = shell_exec($cmd);
        if ($resultado === null) {
            $resultado = "Error: no se pudo ejecutar el test.";
        }
    }
}
?>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TDH – <?php echo htmlspecialchars($titulo ?: 'Ejercicios'); ?></title>
    <link rel="stylesheet" href="assets/style.css">
    <style>
        .output-block {
            background: #0f172a;
            color: #e2e8f0;
            border-radius: 8px;
            padding: 1.5rem;
            font-family: 'Courier New', Courier, monospace;
            font-size: 0.9rem;
            line-height: 1.6;
            white-space: pre-wrap;
            word-break: break-all;
            overflow-x: auto;
        }
        .output-block .ok   { color: #34d399; }
        .output-block .fail { color: #f87171; }
        .btn-bar { display: flex; gap: 0.75rem; flex-wrap: wrap; margin-bottom: 1.25rem; }
        .test-nav { display: flex; gap: 0.5rem; flex-wrap: wrap; margin-top: 1rem; }
        .test-nav a { flex: 1; min-width: 140px; text-align: center; }
    </style>
    <script>
        function reejecutar() {
            document.getElementById('resultado').innerHTML =
                '<div class="loading">🔄 Ejecutando… Por favor espera.</div>';
            fetch('run-exercise.php?test=<?php echo urlencode($test); ?>')
                .then(r => r.text())
                .then(html => {
                    const parser  = new DOMParser();
                    const doc     = parser.parseFromString(html, 'text/html');
                    const bloque  = doc.getElementById('resultado');
                    document.getElementById('resultado').innerHTML =
                        bloque ? bloque.innerHTML : html;
                })
                .catch(e => {
                    document.getElementById('resultado').innerHTML =
                        '<div style="color:#f87171">❌ Error: ' + e + '</div>';
                });
        }
    </script>
</head>
<body>
    <header class="header">
        <nav class="nav-container">
            <a href="index.php" class="logo">🧪 TDH Testing Lab</a>
            <ul class="nav-links">
                <li><a href="test-results.php">Tests</a></li>
                <li><a href="autograding-report.php">Autograding</a></li>
                <li><a href="phpinfo.php">PHP Info</a></li>
            </ul>
        </nav>
    </header>

    <main class="main-content">
        <section class="hero">
            <h1>🔬 <?php echo htmlspecialchars($titulo ?: 'Ejecutar Ejercicio'); ?></h1>
            <p>Salida del script de prueba manual del ejercicio</p>
        </section>

        <div class="card">
            <div class="btn-bar">
                <?php if (!isset($error)): ?>
                <button onclick="reejecutar()" class="btn success">▶ Volver a ejecutar</button>
                <?php endif; ?>
                <a href="index.php" class="btn">← Inicio</a>
            </div>

            <div id="resultado">
                <?php if (isset($error)): ?>
                <div class="status error">⚠️ <?php echo htmlspecialchars($error); ?></div>
                <?php else: ?>
                <pre class="output-block"><?php echo htmlspecialchars($resultado); ?></pre>
                <?php endif; ?>
            </div>

            <div class="test-nav">
                <?php foreach ($titulos as $key => $nom): ?>
                <a href="run-exercise.php?test=<?php echo urlencode($key); ?>"
                   class="btn <?php echo $key === $test ? 'success' : ''; ?>">
                    <?php echo htmlspecialchars($nom); ?>
                </a>
                <?php endforeach; ?>
            </div>
        </div>
    </main>
</body>
</html>
