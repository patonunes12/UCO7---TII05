<!DOCTYPE html>
<html lang="pt-br">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Solidariza Conectando Doadores e Causa</title>
    <link rel="stylesheet" href="./assets/css/style.css">
</head>
<body>
    <header>
        <div class="cabecalho-principal">
            <nav class="navbar">
                <div class="logo">
                    <a href=index.php>
                        <img src="./assets/img/logo.png" alt="">
                        <h1>Solidariza</h1>
                    </a>
                </div> 
                <button class="menu-toggle" arial-label="Abrir menu">
                    <span class="linha"></span>
                    <span class="linha"></span>
                    <span class="linha"></span>
                </button>
                <ul class="menu-links">
                    <li><a href="index.php">Inicio </a></li>
                    <li><a href="#campanhas">Campanhas </a></li>

                    <php? if ($estalogado): ?>

                    <li><a href="painel.php" class="link-entrar">Olá, <?php echo htmlspecialchars($primeiroNome);?></a></li>
                    <li><a href="actions/auth_logout.php">Sair </a></li>
                    <?php else: ?>
                    <li><a href="login.php">Entrar</a></li>
                    <li><a href="cadastrar.php">cadastrar </a></li>
                    <?php endif; ?>
                </ul>
            </nav>    
        </div>   
    </header>

