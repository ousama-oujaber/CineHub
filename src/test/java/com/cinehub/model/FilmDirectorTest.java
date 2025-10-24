package com.cinehub.model;

import org.junit.jupiter.api.Test;

import java.time.Year;

import static org.junit.jupiter.api.Assertions.*;

public class FilmDirectorTest {

    @Test
    public void testGetFormattedDuration_hoursAndMinutes() {
        Film film = new Film("Test", 2020, 169, "desc", 8.5);
        assertEquals("2h 49m", film.getFormattedDuration());

        Film shortFilm = new Film("Short", 2021, 45, "desc", 7.0);
        assertEquals("45m", shortFilm.getFormattedDuration());

        Film nullDuration = new Film("NoDur", 2022, null, "desc", 5.0);
        assertEquals("N/A", nullDuration.getFormattedDuration());
    }

    @Test
    public void testIsValid_edgeCases() {
        // Valid film
        Film film = new Film("Valid", Year.now().getValue(), 120, "desc", 7.5);
        assertTrue(film.isValid());

        // Invalid rating
        Film badRating = new Film("BadRating", 2020, 100, "desc", 11.0);
        assertFalse(badRating.isValid());

        // Negative duration
        Film negDuration = new Film("NegDur", 2019, -10, "desc", 5.0);
        assertFalse(negDuration.isValid());

        // Future release year
        Film future = new Film("Future", Year.now().getValue() + 1, 100, "desc", 6.0);
        assertFalse(future.isValid());

        // Null rating allowed
        Film nullRating = new Film("NullRating", 2018, 90, "desc", null);
        assertTrue(nullRating.isValid());
    }

    @Test
    public void testDirectorAddFilmAndFullName() {
        Director director = new Director("Ava", "Martinez");
        Film film = new Film("Interstellar", 2014, 169, "desc", 9.1);

        director.addFilm(film);

        assertEquals(director, film.getDirector());
        assertTrue(director.getFilms().contains(film));
        assertEquals("Ava Martinez", director.getFullName());
    }
}
