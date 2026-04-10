package ru.ze.attempt;

import ru.ze.attempt.models.concretes.Platform;
import ru.ze.attempt.models.concretes.PlatformTerminal;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

//TIP To <b>Run</b> code, press <shortcut actionId="Run"/> or
// click the <icon src="AllIcons.Actions.Execute"/> icon in the gutter.
public class Main {
    public static void main(String[] args) {
        PlatformTerminal platformTerminal=new PlatformTerminal(
                new Platform(
                        "jdbc:postgresql://localhost:5432/movie_platform2",
                        "postgres",
                        "12345"
                )
        );

    }
}