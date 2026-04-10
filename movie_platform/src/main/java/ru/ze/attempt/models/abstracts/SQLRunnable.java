package ru.ze.attempt.models.abstracts;

import java.sql.SQLException;

public interface SQLRunnable {
    void run() throws SQLException;
}
