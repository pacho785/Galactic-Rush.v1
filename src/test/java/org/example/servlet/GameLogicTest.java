package org.example.servlet;


import org.example.Main;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;
import static org.junit.jupiter.api.Assertions.*;

public class GameLogicTest {

    private Main main;

    @BeforeEach
    void setUp() {
        main = new Main();
    }

    @Test
    void testStartGameSetsPlayerName() {
        main.startGame("Nico");
        assertEquals("Nico", main.getPlayerName(), "El nombre del jugador debería ser 'Nico'");
    }

    @Test
    void testScoreStartsAtZero() {
        main.startGame("Nico");
        assertEquals(0, main.getScore(), "El puntaje inicial debería ser 0");
    }

    @Test
    void testRestartResetsGame() {
        main.startGame("Nico");
        main.setScore(100);
        main.restartGame();
        assertEquals(0, main.getScore(), "El puntaje debería reiniciarse a 0");
    }
}
