<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Welcome to the Galactic Rush</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: radial-gradient(circle at top, #1e1f29, #0b0c10);
            color: #f5f5f5;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .container {
            background-color: #222;
            padding: 30px;
            border-radius: 15px;
            box-shadow: 0 0 20px #00ffff55;
            max-width: 600px;
            text-align: center;
        }
        h1 {
            color: #00ffff;
            margin-bottom: 10px;
        }
        p {
            line-height: 1.6;
            color: #ccc;
        }
        input[type="text"] {
            padding: 8px;
            border-radius: 8px;
            border: none;
            width: 80%;
            margin-bottom: 15px;
        }
        input[type="submit"] {
            background-color: #00ffff;
            border: none;
            color: #000;
            padding: 10px 20px;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }
        input[type="submit"]:hover {
            background-color: #00cccc;
        }
    </style>
</head>
<body>

<div class="container">
    <h1>Galactic Rush</h1>
    <h3>Welcome, traveler!</h3>
    <p>
        3018 D.C. Los humanos coexisten con robots, y los viajes interestelares son parte de la vida cotidiana.
        Estas a bordo de la nave espacial <strong>Galactic Rush</strong>, a punto de enfrentarte al desafio <em>UFO challenge</em>.
        Tus decisiones determinaran tu destino.
    </p>
    <form action="startGame" method="post">
            <label for="playerName">Tu nombre viajero:</label><br>
            <input type="text" id="playerName" name="playerName" required><br>
            <input type="submit" value="Start Game">
    </form>
</div>
</body>
</html>