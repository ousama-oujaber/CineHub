package com.cinehub.service;

import com.cinehub.model.Film;
import com.cinehub.model.Director;
import com.cinehub.model.Category;
import com.cinehub.repository.FilmRepository;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.Year;
import java.util.List;

@Service
@Transactional
public class FilmService {

    private final FilmRepository filmRepo;
    private final DirectorService directorService;
    private final CategoryService categoryService;

    public FilmService(FilmRepository filmRepo, DirectorService directorService, CategoryService categoryService) {
        this.filmRepo = filmRepo;
        this.directorService = directorService;
        this.categoryService = categoryService;
    }

    public Film create(Film film, Long directorId, Long categoryId) {
        validate(film);

        if (filmRepo.existsByTitleAndReleaseYear(film.getTitle(), film.getReleaseYear()))
            throw new IllegalArgumentException("Film already exists");

        film.setDirector(directorService.getById(directorId));
        film.setCategory(categoryService.getById(categoryId));

        return filmRepo.save(film);
    }

    public List<Film> getAll() {
        return filmRepo.findAll();
    }

    public Film getById(Long id) {
        return filmRepo.findById(id)
                .orElseThrow(() -> new RuntimeException("Film not found"));
    }

    public Film update(Long id, Film updated, Long directorId, Long categoryId) {
        Film film = getById(id);
        validate(updated);

        if (!film.getTitle().equals(updated.getTitle()) ||
                !film.getReleaseYear().equals(updated.getReleaseYear())) {
            if (filmRepo.existsByTitleAndReleaseYear(updated.getTitle(), updated.getReleaseYear()))
                throw new IllegalArgumentException("Film already exists");
        }

        film.setTitle(updated.getTitle());
        film.setReleaseYear(updated.getReleaseYear());
        film.setDuration(updated.getDuration());
        film.setSynopsis(updated.getSynopsis());
        film.setRating(updated.getRating());
        if (directorId != null) {
            film.setDirector(directorService.getById(directorId));
        }
        if (categoryId != null) {
            film.setCategory(categoryService.getById(categoryId));
        }

        return filmRepo.save(film);
    }

    public void delete(Long id) {
        if (!filmRepo.existsById(id))
            throw new RuntimeException("Film not found");
        filmRepo.deleteById(id);
    }

    public List<Film> search(String term) {
        return (term == null || term.isBlank()) ? getAll() : filmRepo.searchFilms(term);
    }

    public List<Film> getAllFilms() {
        return getAll();
    }

    public Film getFilmById(Long id) {
        return getById(id);
    }

    public Film createFilm(Film film, Long directorId, Long categoryId) {
        return create(film, directorId, categoryId);
    }

    public Film updateFilm(Long id, Film film, Long directorId, Long categoryId) {
        return update(id, film, directorId, categoryId);
    }

    public void deleteFilm(Long id) {
        delete(id);
    }

    public List<Film> searchFilms(String term) {
        return search(term);
    }

    public List<Film> getFilmsByTitle(String title) {
        return filmRepo.findByTitleContainingIgnoreCase(title);
    }

    public List<Film> getFilmsByYear(Integer year) {
        return filmRepo.findByReleaseYear(year);
    }

    public List<Film> getFilmsByYearRange(Integer start, Integer end) {
        return filmRepo.findByReleaseYearBetween(start, end);
    }

    public List<Film> getFilmsByDirector(Long directorId) {
        return filmRepo.findByDirector_IdDirector(directorId);
    }

    public List<Film> getFilmsByCategory(Long categoryId) {
        return filmRepo.findByCategory_IdCategory(categoryId);
    }

    public List<Film> getFilmsByCategoryName(String categoryName) {
        return filmRepo.findByCategory_NameContainingIgnoreCase(categoryName);
    }

    public List<Film> getFilmsByDirectorAndCategory(Long directorId, Long categoryId) {
        return filmRepo.findByDirector_IdDirectorAndCategory_IdCategory(directorId, categoryId);
    }

    public List<Film> getFilmsByRatingRange(Double min, Double max) {
        return filmRepo.findByRatingBetween(min, max);
    }

    public List<Film> getFilmsByMinRating(Double min) {
        return filmRepo.findByRatingGreaterThanEqual(min);
    }

    public List<Film> getTopRatedFilms() {
        return filmRepo.findAll().stream()
                .filter(f -> f.getRating() != null)
                .sorted((a,b) -> Double.compare(b.getRating(), a.getRating()))
                .toList();
    }

    public List<Film> getRecentFilms(Integer year) {
        return filmRepo.findByReleaseYearGreaterThanEqual(year);
    }

    public List<Film> getFilmsOrderedByYear() {
        return filmRepo.findAllByOrderByReleaseYearAsc();
    }

    public List<Film> getUnratedFilms() {
        return filmRepo.findByRatingIsNull();
    }

    public Double getAverageRating() {
        return filmRepo.findAverageRating();
    }

    public Double getAverageRatingByCategory(Long categoryId) {
        return filmRepo.findAverageRatingByCategory(categoryId);
    }

    public long getTotalCount() {
        return filmRepo.count();
    }

    private void validate(Film film) {
        if (film.getTitle() == null || film.getTitle().isBlank())
            throw new IllegalArgumentException("Title required");

        if (film.getReleaseYear() > Year.now().getValue())
            throw new IllegalArgumentException("Invalid year");

        if (film.getDuration() != null && film.getDuration() <= 0)
            throw new IllegalArgumentException("Duration must be positive");

        if (film.getRating() != null && (film.getRating() < 0 || film.getRating() > 10))
            throw new IllegalArgumentException("Rating must be 0–10");
    }
}
