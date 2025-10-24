package com.cinehub.controller;

import com.cinehub.model.Film;
import com.cinehub.service.FilmService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/films")
@CrossOrigin(origins = "*")
public class FilmController {

    private final FilmService filmService;

    @Autowired
    public FilmController(FilmService filmService) {
        this.filmService = filmService;
    }

    @GetMapping
    public ResponseEntity<List<Film>> getAllFilms() {
        List<Film> films = filmService.getAllFilms();
        return ResponseEntity.ok(films);
    }

    @GetMapping("/{id}")
    public ResponseEntity<Film> getFilmById(@PathVariable Long id) {
        try {
            Film film = filmService.getFilmById(id);
            return ResponseEntity.ok(film);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }

    @PostMapping
    public ResponseEntity<?> createFilm(@RequestBody Map<String, Object> request) {
        try {
            // Extract film data
            @SuppressWarnings("unchecked")
            Map<String, Object> filmData = (Map<String, Object>) request.get("film");
            Long directorId = ((Number) request.get("directorId")).longValue();
            Long categoryId = ((Number) request.get("categoryId")).longValue();

            Film film = new Film();
            film.setTitle((String) filmData.get("title"));
            if (filmData.get("releaseYear") != null) {
                film.setReleaseYear(((Number) filmData.get("releaseYear")).intValue());
            }
            if (filmData.get("duration") != null) {
                film.setDuration(((Number) filmData.get("duration")).intValue());
            }
            film.setSynopsis((String) filmData.get("synopsis"));
            if (filmData.get("rating") != null) {
                film.setRating(((Number) filmData.get("rating")).doubleValue());
            }

            Film createdFilm = filmService.createFilm(film, directorId, categoryId);
            return ResponseEntity.status(HttpStatus.CREATED).body(createdFilm);
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        } catch (RuntimeException e) {
            return ResponseEntity.status(HttpStatus.NOT_FOUND)
                    .body(Map.of("error", e.getMessage()));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "Failed to create film: " + e.getMessage()));
        }
    }

    @PutMapping("/{id}")
    public ResponseEntity<?> updateFilm(@PathVariable Long id, @RequestBody Map<String, Object> request) {
        try {
            // Extract film data
            @SuppressWarnings("unchecked")
            Map<String, Object> filmData = (Map<String, Object>) request.get("film");
            Long directorId = request.get("directorId") != null ?
                    ((Number) request.get("directorId")).longValue() : null;
            Long categoryId = request.get("categoryId") != null ?
                    ((Number) request.get("categoryId")).longValue() : null;

            // Create film object with updates
            Film film = new Film();
            film.setTitle((String) filmData.get("title"));
            if (filmData.get("releaseYear") != null) {
                film.setReleaseYear(((Number) filmData.get("releaseYear")).intValue());
            }
            if (filmData.get("duration") != null) {
                film.setDuration(((Number) filmData.get("duration")).intValue());
            }
            film.setSynopsis((String) filmData.get("synopsis"));
            if (filmData.get("rating") != null) {
                film.setRating(((Number) filmData.get("rating")).doubleValue());
            }

            Film updatedFilm = filmService.updateFilm(id, film, directorId, categoryId);
            return ResponseEntity.ok(updatedFilm);
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "Failed to update film: " + e.getMessage()));
        }
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteFilm(@PathVariable Long id) {
        try {
            filmService.deleteFilm(id);
            return ResponseEntity.ok().body(Map.of("message", "Film deleted successfully"));
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "Failed to delete film: " + e.getMessage()));
        }
    }

    @GetMapping("/search")
    public ResponseEntity<List<Film>> searchFilms(@RequestParam(required = false) String term) {
        List<Film> films = filmService.searchFilms(term);
        return ResponseEntity.ok(films);
    }

    @GetMapping("/title/{title}")
    public ResponseEntity<List<Film>> getFilmsByTitle(@PathVariable String title) {
        List<Film> films = filmService.getFilmsByTitle(title);
        return ResponseEntity.ok(films);
    }

    @GetMapping("/year/{year}")
    public ResponseEntity<List<Film>> getFilmsByYear(@PathVariable Integer year) {
        List<Film> films = filmService.getFilmsByYear(year);
        return ResponseEntity.ok(films);
    }

    @GetMapping("/year-range")
    public ResponseEntity<List<Film>> getFilmsByYearRange(
            @RequestParam Integer start,
            @RequestParam Integer end) {
        List<Film> films = filmService.getFilmsByYearRange(start, end);
        return ResponseEntity.ok(films);
    }

    @GetMapping("/director/{directorId}")
    public ResponseEntity<List<Film>> getFilmsByDirector(@PathVariable Long directorId) {
        List<Film> films = filmService.getFilmsByDirector(directorId);
        return ResponseEntity.ok(films);
    }

    @GetMapping("/category/{categoryId}")
    public ResponseEntity<List<Film>> getFilmsByCategory(@PathVariable Long categoryId) {
        List<Film> films = filmService.getFilmsByCategory(categoryId);
        return ResponseEntity.ok(films);
    }

    @GetMapping("/category-name/{categoryName}")
    public ResponseEntity<List<Film>> getFilmsByCategoryName(@PathVariable String categoryName) {
        List<Film> films = filmService.getFilmsByCategoryName(categoryName);
        return ResponseEntity.ok(films);
    }

    @GetMapping("/director/{directorId}/category/{categoryId}")
    public ResponseEntity<List<Film>> getFilmsByDirectorAndCategory(
            @PathVariable Long directorId,
            @PathVariable Long categoryId) {
        List<Film> films = filmService.getFilmsByDirectorAndCategory(directorId, categoryId);
        return ResponseEntity.ok(films);
    }

    @GetMapping("/rating")
    public ResponseEntity<List<Film>> getFilmsByRating(
            @RequestParam(required = false) Double min,
            @RequestParam(required = false) Double max) {
        List<Film> films;
        if (min != null && max != null) {
            films = filmService.getFilmsByRatingRange(min, max);
        } else if (min != null) {
            films = filmService.getFilmsByMinRating(min);
        } else {
            films = filmService.getAllFilms();
        }
        return ResponseEntity.ok(films);
    }

    @GetMapping("/top-rated")
    public ResponseEntity<List<Film>> getTopRatedFilms() {
        List<Film> films = filmService.getTopRatedFilms();
        return ResponseEntity.ok(films);
    }

    @GetMapping("/recent")
    public ResponseEntity<List<Film>> getRecentFilms(@RequestParam Integer year) {
        List<Film> films = filmService.getRecentFilms(year);
        return ResponseEntity.ok(films);
    }

    @GetMapping("/by-year")
    public ResponseEntity<List<Film>> getFilmsOrderedByYear() {
        List<Film> films = filmService.getFilmsOrderedByYear();
        return ResponseEntity.ok(films);
    }

    @GetMapping("/unrated")
    public ResponseEntity<List<Film>> getUnratedFilms() {
        List<Film> films = filmService.getUnratedFilms();
        return ResponseEntity.ok(films);
    }

    @GetMapping("/average-rating")
    public ResponseEntity<Map<String, Double>> getAverageRating() {
        Double average = filmService.getAverageRating();
        return ResponseEntity.ok(Map.of("averageRating", average != null ? average : 0.0));
    }

    @GetMapping("/average-rating/category/{categoryId}")
    public ResponseEntity<Map<String, Double>> getAverageRatingByCategory(@PathVariable Long categoryId) {
        Double average = filmService.getAverageRatingByCategory(categoryId);
        return ResponseEntity.ok(Map.of("categoryId", categoryId.doubleValue(),
                                       "averageRating", average != null ? average : 0.0));
    }

    @GetMapping("/count")
    public ResponseEntity<Map<String, Long>> getTotalCount() {
        long count = filmService.getTotalCount();
        return ResponseEntity.ok(Map.of("total", count));
    }
}
