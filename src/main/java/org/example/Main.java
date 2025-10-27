package org.example;


public class Main {
    private String playerName;
    private int score;

    public void startGame(String name) {
        this.playerName = name;
        this.score = 0;
    }

    public void restartGame() {
        this.score = 0;
    }

    public String getPlayerName() {
        return playerName;
    }

    public int getScore() {
        return score;
    }

    public void setScore(int score) {
        this.score = score;
    }
}
