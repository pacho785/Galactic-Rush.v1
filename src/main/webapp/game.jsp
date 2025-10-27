<!-- html -->
<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<c:url value="/game" var="gameUrl"/>
<c:url value="/restart" var="restartUrl"/>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Galactic Rush - Misión</title>
    <style>
        body {
            font-family: 'Orbitron', sans-serif;
            background: radial-gradient(circle at top, #0b0c10, #1f2833);
            color: #c5c6c7;
            text-align: center;
            padding-top: 80px;
        }
        h1 { color: #66fcf1; }
        .question {
            margin: 40px auto;
            max-width: 700px;
            background-color: #1b1b1b;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 0 20px #45a29e;
        }
        .option { display: inline-block; margin: 15px; }
        button {
            background-color: #45a29e;
            color: #0b0c10;
            border: none;
            padding: 10px 25px;
            font-size: 1.1em;
            border-radius: 10px;
            cursor: pointer;
            transition: 0.3s;
        }
        button:hover { background-color: #66fcf1; }
        .meta { margin-top: 12px; color: #9aa0a6; font-size: 0.9em; }
    </style>
</head>
<body>

    <h1>🚀 Galactic Rush 🚀</h1>

    <div class="question">
        <h2>
            <c:choose>
                <c:when test="${sessionScope.currentStep == 'start'}">
                    Perdiste la memoria. ¿Aceptas el desafío OVNI?
                </c:when>

                <c:when test="${sessionScope.currentStep == 'bridge'}">
                    ¿Vas a subir al puente del capitán?
                </c:when>

                <c:when test="${sessionScope.currentStep == 'identity'}">
                    El capitán te mira fijamente... ¿Quién eres?
                </c:when>

                <c:when test="${sessionScope.currentStep == 'victory'}">
                    🏆 ¡Felicitaciones, <c:out value="${sessionScope.playerName}" />! Recordaste quién eras y salvaste la nave.
                </c:when>

                <c:when test="${sessionScope.currentStep == 'defeat'}">
                    💀 Misión fallida. La tripulación no sobrevivió al encuentro con el OVNI.
                </c:when>

                <c:otherwise>
                    <c:out value="${sessionScope.currentStep}" />
                </c:otherwise>
            </c:choose>
        </h2>

        <div class="meta">
            Jugador: <c:out value="${sessionScope.playerName}" default="Anónimo"/>
        </div>

        <br/>

        <c:choose>
            <c:when test="${sessionScope.currentStep == 'start'}">
                <form action="${gameUrl}" method="post">
                    <input type="hidden" name="step" value="start"/>
                    <button type="submit" name="answer" value="accept">Aceptar el desafío</button>
                    <button type="submit" name="answer" value="reject">Rechazar</button>
                </form>
            </c:when>

            <c:when test="${sessionScope.currentStep == 'bridge'}">
                <form action="${gameUrl}" method="post">
                    <input type="hidden" name="step" value="bridge"/>
                    <button type="submit" name="answer" value="go">Subir al puente</button>
                    <button type="submit" name="answer" value="stay">Quedarse abajo</button>
                </form>
            </c:when>

            <c:when test="${sessionScope.currentStep == 'identity'}">
                <form action="${gameUrl}" method="post">
                    <input type="hidden" name="step" value="identity"/>
                    <button type="submit" name="answer" value="truth">Decir la verdad</button>
                    <button type="submit" name="answer" value="lie">Mentir</button>
                </form>
            </c:when>

            <c:when test="${sessionScope.currentStep == 'victory' || sessionScope.currentStep == 'defeat'}">
                <form action="${restartUrl}" method="post">
                    <button type="submit">🔁 Reiniciar</button>
                </form>
            </c:when>
        </c:choose>
    </div>

</body>
</html>
