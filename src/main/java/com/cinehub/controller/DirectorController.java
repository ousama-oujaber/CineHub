package com.cinehub.controller;

import com.cinehub.model.Director;
import com.cinehub.service.DirectorService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/directors")
@CrossOrigin(origins = "*")
public class DirectorController {

    private final DirectorService directorService;

    @Autowired
    public DirectorController(DirectorService directorService) {
        this.directorService = directorService;
    }

    @GetMapping
    public ResponseEntity<List<Director>> getAllDirectors() {
        List<Director> directors = directorService.getAllDirectors();
        return ResponseEntity.ok(directors);
    }

    @GetMapping("/{id}")
    public ResponseEntity<Director> getDirectorById(@PathVariable Long id) {
        try {
            Director director = directorService.getDirectorById(id);
            return ResponseEntity.ok(director);
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        }
    }

    @PostMapping
    public ResponseEntity<?> createDirector(@RequestBody Director director) {
        try {
            Director createdDirector = directorService.createDirector(director);
            return ResponseEntity.status(HttpStatus.CREATED).body(createdDirector);
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "Failed to create director: " + e.getMessage()));
        }
    }

    @PutMapping("/{id}")
    public ResponseEntity<?> updateDirector(@PathVariable Long id, @RequestBody Director director) {
        try {
            Director updatedDirector = directorService.updateDirector(id, director);
            return ResponseEntity.ok(updatedDirector);
        } catch (IllegalArgumentException e) {
            return ResponseEntity.badRequest().body(Map.of("error", e.getMessage()));
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "Failed to update director: " + e.getMessage()));
        }
    }

    @DeleteMapping("/{id}")
    public ResponseEntity<?> deleteDirector(@PathVariable Long id) {
        try {
            directorService.deleteDirector(id);
            return ResponseEntity.ok().body(Map.of("message", "Director deleted successfully"));
        } catch (IllegalStateException e) {
            return ResponseEntity.status(HttpStatus.CONFLICT)
                    .body(Map.of("error", e.getMessage()));
        } catch (RuntimeException e) {
            return ResponseEntity.notFound().build();
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "Failed to delete director: " + e.getMessage()));
        }
    }

    @GetMapping("/search")
    public ResponseEntity<List<Director>> searchDirectors(@RequestParam(required = false) String term) {
        List<Director> directors = directorService.searchDirectors(term);
        return ResponseEntity.ok(directors);
    }

    @GetMapping("/nationality/{nationality}")
    public ResponseEntity<List<Director>> getDirectorsByNationality(@PathVariable String nationality) {
        List<Director> directors = directorService.getDirectorsByNationality(nationality);
        return ResponseEntity.ok(directors);
    }

    @GetMapping("/birth-date")
    public ResponseEntity<List<Director>> getDirectorsByBirthDateRange(
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate start,
            @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate end) {
        List<Director> directors = directorService.getDirectorsByBirthDateRange(start, end);
        return ResponseEntity.ok(directors);
    }

    @GetMapping("/with-films")
    public ResponseEntity<List<Director>> getDirectorsWithFilms() {
        List<Director> directors = directorService.getDirectorsWithFilms();
        return ResponseEntity.ok(directors);
    }

    @GetMapping("/without-films")
    public ResponseEntity<List<Director>> getDirectorsWithoutFilms() {
        List<Director> directors = directorService.getDirectorsWithoutFilms();
        return ResponseEntity.ok(directors);
    }

    @GetMapping("/top")
    public ResponseEntity<List<Director>> getTopDirectors() {
        List<Director> directors = directorService.getTopDirectors();
        return ResponseEntity.ok(directors);
    }

    @GetMapping("/{id}/film-count")
    public ResponseEntity<?> getFilmCount(@PathVariable Long id) {
        try {
            long count = directorService.getFilmCountByDirector(id);
            return ResponseEntity.ok(Map.of("directorId", id, "filmCount", count));
        } catch (Exception e) {
            return ResponseEntity.status(HttpStatus.INTERNAL_SERVER_ERROR)
                    .body(Map.of("error", "Failed to get film count: " + e.getMessage()));
        }
    }

    @GetMapping("/count")
    public ResponseEntity<Map<String, Long>> getTotalCount() {
        long count = directorService.getTotalCount();
        return ResponseEntity.ok(Map.of("total", count));
    }
}
